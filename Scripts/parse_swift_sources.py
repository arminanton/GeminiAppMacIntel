#!/usr/bin/env python3
from __future__ import annotations

import argparse
import subprocess
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description="Parse Swift sources using swiftc -frontend -parse.")
    parser.add_argument("--blueprint-root", required=True, type=Path)
    args = parser.parse_args()

    sources_root = args.blueprint_root / "Sources"
    swift_files = sorted(sources_root.rglob("*.swift"))
    failures: list[tuple[Path, str]] = []

    for file_path in swift_files:
        process = subprocess.run(
            ["swiftc", "-frontend", "-parse", str(file_path)],
            capture_output=True,
            text=True,
        )
        if process.returncode != 0:
            failures.append((file_path, process.stderr))

    if failures:
        for file_path, stderr in failures:
            print(f"FAIL {file_path}")
            print(stderr)
        raise SystemExit(1)

    print(f"Parsed {len(swift_files)} Swift files successfully.")


if __name__ == "__main__":
    main()
