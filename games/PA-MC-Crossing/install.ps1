# Windows PowerShell 5.1+ or PowerShell 7. Never installs software or starts the launcher.
[CmdletBinding()]
param([string]$Instances, [string]$Archive)
$ErrorActionPreference = 'Stop'
if (-not $Instances) {
    Write-Output 'No changes. Confirm an existing Prism instances folder, then use -Instances <path>.'
    Write-Output 'Missing Prism? Ask permission first. https://prismlauncher.org/download/windows/'
    Write-Output 'WinGet: winget show --id PrismLauncher.PrismLauncher -e --source winget'
    Write-Output 'Let the player sign in. Use Prism Java management for Java 21. See HANDOFF.md.'
    return
}
$root = Get-Item -LiteralPath $Instances
if (-not ($root -is [IO.DirectoryInfo])) { throw 'Expected an existing Prism instances directory.' }
$name = 'Crossing-cb71cb477428'
$dest = Join-Path $root.FullName $name
if (Test-Path -LiteralPath $dest) { throw "Already exists, left untouched: $dest" }

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.IO.Compression
$url = 'https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.3.0-cb71cb477428/Crossing-cb71cb477428-Prism.zip'
$zipHash = 'ffcb4fe7571360e8b3e4c0ec3cd47a7d415016f370e2beec8b0ad3227ffad0df'
$jarHash = '66db53959ac68c59c19a1805b80521995b562879b3f00365c7500d8c25853774'
$jar = '.minecraft/mods/farroads-0.1-cb71cb477428.jar'
if ($Archive) {
    $stream = [IO.File]::OpenRead((Get-Item -LiteralPath $Archive).FullName)
} else {
    Add-Type -AssemblyName System.Net.Http
    $http = [Net.Http.HttpClient]::new()
    try {
        $http.MaxResponseContentBufferSize = 10000000
        $stream = [IO.MemoryStream]::new($http.GetByteArrayAsync($url).GetAwaiter().GetResult())
    } finally { $http.Dispose() }
}
try {
    if ((Get-FileHash -InputStream $stream -Algorithm SHA256).Hash -ne $zipHash) {
        throw 'ZIP SHA-256 mismatch. Nothing installed.'
    }
    $stream.Position = 0
    $zip = [IO.Compression.ZipArchive]::new($stream, [IO.Compression.ZipArchiveMode]::Read)
    try {
        $entry = $zip.GetEntry("$name/$jar").Open()
        try {
            if ((Get-FileHash -InputStream $entry -Algorithm SHA256).Hash -ne $jarHash) {
                throw 'Player JAR SHA-256 mismatch. Nothing installed.'
            }
        } finally { $entry.Dispose() }
        New-Item -ItemType Directory -Path $dest | Out-Null
        New-Item -ItemType Directory -Path (Join-Path $dest '.minecraft/mods') | Out-Null
        foreach ($file in @('mmc-pack.json', 'instance.cfg', $jar)) {
            $path = Join-Path $dest $file
            [IO.Compression.ZipFileExtensions]::ExtractToFile($zip.GetEntry("$name/$file"), $path, $false)
            $entry = $zip.GetEntry("$name/$file").Open()
            try {
                $expected = (Get-FileHash -InputStream $entry -Algorithm SHA256).Hash
                if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected) {
                    throw "Readback failed: $path"
                }
            } finally { $entry.Dispose() }
        }
    } finally { $zip.Dispose() }
} finally { $stream.Dispose() }
Write-Output "Verified ZIP $zipHash and JAR $jarHash"
Write-Output "Installed: $dest. Runtime downloads pending in Prism. Game not started."
