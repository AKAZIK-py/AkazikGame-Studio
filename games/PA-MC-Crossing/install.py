"""Install one checksum-pinned Crossing instance. Never starts a process."""
import argparse
import hashlib
import io
from pathlib import Path
import urllib.request
import zipfile

NAME = "Crossing-cb71cb477428"
URL = ("https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/"
       "crossing-v0.3.0-cb71cb477428/Crossing-cb71cb477428-Prism.zip")
ZIP_SHA = "ffcb4fe7571360e8b3e4c0ec3cd47a7d415016f370e2beec8b0ad3227ffad0df"
JAR_SHA = "66db53959ac68c59c19a1805b80521995b562879b3f00365c7500d8c25853774"
JAR = ".minecraft/mods/farroads-0.1-cb71cb477428.jar"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--instances", type=Path, required=True,
                        help="Existing Prism instances directory")
    parser.add_argument("--archive", type=Path, help="Use a local release ZIP")
    args = parser.parse_args()
    dest = args.instances.expanduser().resolve(strict=True) / NAME
    if dest.exists() or dest.is_symlink():
        raise SystemExit(f"Already exists, left untouched: {dest}")
    with (args.archive.open("rb") if args.archive else
          urllib.request.urlopen(URL, timeout=60)) as source:
        data = source.read(10_000_000)
    if hashlib.sha256(data).hexdigest() != ZIP_SHA:
        raise SystemExit("Release ZIP SHA-256 mismatch")
    with zipfile.ZipFile(io.BytesIO(data)) as package:
        files = {name: package.read(f"{NAME}/{name}")
                 for name in ("mmc-pack.json", JAR, "instance.cfg")}
    if hashlib.sha256(files[JAR]).hexdigest() != JAR_SHA:
        raise SystemExit("Player JAR SHA-256 mismatch")
    dest.mkdir()
    (dest / JAR).parent.mkdir(parents=True)
    for name, content in files.items():
        path = dest / name
        with path.open("xb") as output:
            output.write(content)
        if path.read_bytes() != content:
            raise SystemExit(f"Verification failed: {path}")
    print(f"SHA-256 ZIP {ZIP_SHA}\nSHA-256 JAR {JAR_SHA}")
    print(f"Prism instance installed: {dest}")
    print("Runtime downloads pending in Prism. Game not started.")


if __name__ == "__main__":
    main()
