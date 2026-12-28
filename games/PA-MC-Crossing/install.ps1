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
$name = 'Crossing-aabd9dec1609'
$dest = Join-Path $root.FullName $name
if (Test-Path -LiteralPath $dest) { throw "Already exists, left untouched: $dest" }

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.IO.Compression
$url = 'https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.2.0-aabd9dec1609/Crossing-aabd9dec1609-Prism.zip'
$zipHash = 'dd24eea90dd49dc9294914a9add7eb75c5b4a0f4ca9777a492de98eaf28e4a3b'
$jarHash = '90946d189fd40bb6e1ed8336606c2f466038327b6ebe7994a600a495e748c909'
$jar = '.minecraft/mods/farroads-0.1-aabd9dec1609.jar'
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
