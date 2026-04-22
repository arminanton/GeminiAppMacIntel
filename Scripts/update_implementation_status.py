#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
from pathlib import Path

PLACEHOLDER_MARKERS = [
    "Clean-room parity stub",
    "planned parity stub",
    "Status: planned",
]
PARTIAL_MARKERS = [
    "Partial implementation",
    "Status: partial",
]


def status_for_file(path: Path) -> str:
    if not path.exists():
        return "planned"

    text = path.read_text(encoding="utf-8")
    if any(marker in text for marker in PLACEHOLDER_MARKERS):
        return "planned"
    if any(marker in text for marker in PARTIAL_MARKERS):
        return "partial"
    return "implemented"


def update_inventory(blueprint_root: Path) -> None:
    inventory_path = blueprint_root / "Data" / "source_file_inventory.csv"
    rows = list(csv.DictReader(inventory_path.open(encoding="utf-8")))
    for row in rows:
        row["status"] = status_for_file(blueprint_root / row["path"])

    with inventory_path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=["path", "category", "status"])
        writer.writeheader()
        writer.writerows(rows)


def update_path_map(blueprint_root: Path) -> None:
    mapping_path = blueprint_root / "Data" / "observed_to_blueprint_path_map.csv"
    rows = list(csv.DictReader(mapping_path.open(encoding="utf-8")))
    for row in rows:
        row["status"] = status_for_file(blueprint_root / row["blueprint_path"])

    with mapping_path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(
            handle,
            fieldnames=["observed_path", "target", "blueprint_path", "status", "notes"],
        )
        writer.writeheader()
        writer.writerows(rows)


def main() -> None:
    parser = argparse.ArgumentParser(description="Refresh implementation status CSVs from actual source files.")
    parser.add_argument("--blueprint-root", required=True, type=Path)
    args = parser.parse_args()

    update_inventory(args.blueprint_root)
    update_path_map(args.blueprint_root)


if __name__ == "__main__":
    main()
