#!/usr/bin/env python3
"""Import only the 11 STEP dependencies from the original course submission."""
import argparse
import csv
import hashlib
from pathlib import Path, PurePosixPath
import shutil
import tempfile
import zipfile


def import_assets(archive_path: Path, destination: Path) -> int:
    with (destination / "manifest.csv").open(newline="", encoding="utf-8") as file:
        entries = list(csv.DictReader(file))
    with zipfile.ZipFile(archive_path) as archive, tempfile.TemporaryDirectory() as temp:
        staging = Path(temp)
        for item in entries:
            name = item["filename"]
            if Path(name).name != name:
                raise ValueError(f"Unexpected manifest path: {name}")
            matches = [
                m for m in archive.infolist()
                if not m.is_dir() and PurePosixPath(m.filename).name == name
            ]
            if len(matches) != 1 or matches[0].file_size != int(item["bytes"]):
                raise ValueError(f"Missing, duplicate or wrong-sized asset: {name}")
            sha = hashlib.sha256()
            with archive.open(matches[0]) as source, (staging / name).open("wb") as target:
                for block in iter(lambda: source.read(1024 * 1024), b""):
                    sha.update(block)
                    target.write(block)
            if sha.hexdigest() != item["sha256"]:
                raise ValueError(f"Checksum mismatch: {name}")
        # Verify the complete set before publishing any imported geometry.
        for item in entries:
            shutil.move(staging / item["filename"], destination / item["filename"])
    return len(entries)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path, help="Original course submission ZIP")
    args = parser.parse_args()
    cad = Path(__file__).resolve().parents[1] / "hardware" / "cad"
    print(f"Imported {import_assets(args.archive, cad)} verified STEP files.")
