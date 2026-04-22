
#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
from datetime import UTC, datetime
from pathlib import Path

def main() -> None:
    parser = argparse.ArgumentParser(description="Refresh blueprint_manifest.json from the current blueprint tree and an RE kit.")
    parser.add_argument("--re-kit", required=True, type=Path)
    parser.add_argument("--blueprint-root", required=True, type=Path)
    args = parser.parse_args()

    rekit_manifest = json.loads((args.re_kit / "manifest.json").read_text(encoding="utf-8"))
    source_paths = [line.strip() for line in (args.re_kit / "source_paths.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    notifications = [line.strip() for line in (args.re_kit / "notification_channels.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    rpc_methods = [line.strip() for line in (args.re_kit / "rpc_methods.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    map_rows = list(csv.DictReader((args.blueprint_root / "Data" / "observed_to_blueprint_path_map.csv").open(encoding="utf-8")))

    routes = []
    in_routes = False
    for line in (args.re_kit / "routes_and_endpoints.md").read_text(encoding="utf-8").splitlines():
        if line.strip() == "## Gemini web routes embedded in the app":
            in_routes = True
            continue
        if in_routes:
            if line.startswith("## "):
                break
            if line.strip().startswith("- `https://gemini.google.com"):
                routes.append(line.strip()[3:-1])

    implemented = sum(1 for row in map_rows if row["status"] == "implemented")
    partial = sum(1 for row in map_rows if row["status"] == "partial")
    planned = sum(1 for row in map_rows if row["status"] == "planned")
    shared_support_files = len(list((args.blueprint_root / "Sources" / "Shared").rglob("*.swift")))

    manifest = {
        "generated_utc": datetime.now(UTC).isoformat(),
        "observed_bundle_version": rekit_manifest["bundle"]["bundle_version"],
        "observed_update_channel": rekit_manifest["bundle"]["update_channel"],
        "observed_minimum_system_version": rekit_manifest["bundle"]["minimum_system_version"],
        "observed_source_path_count": len(source_paths),
        "implemented_observed_files": implemented,
        "partial_observed_files": partial,
        "planned_observed_files": planned,
        "shared_support_files": shared_support_files,
        "routes": routes,
        "notifications": notifications,
        "rpc_methods": rpc_methods,
        "replacement_targets": ["GeminiIntel", "GeminiIntelLauncher"],
    }

    output = args.blueprint_root / "Data" / "blueprint_manifest.json"
    output.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    print(output)

if __name__ == "__main__":
    main()
