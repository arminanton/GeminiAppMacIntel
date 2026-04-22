
#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path

PREFIX = "googlemac/Janus/MacApplication/"

def map_source_path(src: str) -> tuple[str, str]:
    if not src.startswith(PREFIX):
        raise ValueError(f"Unexpected source path prefix: {src}")
    rel = src[len(PREFIX):]
    if rel.startswith("GeminiAppLauncher/"):
        return "GeminiIntelLauncher", rel[len("GeminiAppLauncher/"):]
    return "GeminiIntelApp", rel

def main() -> None:
    parser = argparse.ArgumentParser(description="Generate a delta-oriented TODO report from a Gemini RE kit.")
    parser.add_argument("--re-kit", required=True, type=Path)
    parser.add_argument("--blueprint-root", required=True, type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    source_paths = [line.strip() for line in (args.re_kit / "source_paths.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    notifications = [line.strip() for line in (args.re_kit / "notification_channels.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    rpc_methods = [line.strip() for line in (args.re_kit / "rpc_methods.txt").read_text(encoding="utf-8").splitlines() if line.strip()]
    feature_rows = list(csv.DictReader((args.re_kit / "feature_matrix.csv").open(encoding="utf-8")))
    manifest_path = args.blueprint_root / "Data" / "blueprint_manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8")) if manifest_path.exists() else {}

    missing_files = []
    planned_files = []
    partial_files = []

    for src in source_paths:
        target, rel = map_source_path(src)
        destination = args.blueprint_root / "Sources" / target / rel
        if not destination.exists():
            missing_files.append((src, str(destination.relative_to(args.blueprint_root))))
            continue

        text = destination.read_text(encoding="utf-8")
        if "Status: planned" in text:
            planned_files.append((src, str(destination.relative_to(args.blueprint_root))))
        elif "Partial implementation" in text or "Status: partial" in text:
            partial_files.append((src, str(destination.relative_to(args.blueprint_root))))

    observed_notifications = set(notifications)
    blueprint_notifications = set(manifest.get("notifications", []))
    new_notifications = sorted(observed_notifications - blueprint_notifications)

    observed_rpcs = set(rpc_methods)
    blueprint_rpcs = set(manifest.get("rpc_methods", []))
    new_rpcs = sorted(observed_rpcs - blueprint_rpcs)

    high_priority = [row for row in feature_rows if row.get("priority") in {"P0", "P1"}]

    lines = []
    lines.append("# GeminiIntel Delta Report")
    lines.append("")
    lines.append(f"- observed source paths: {len(source_paths)}")
    lines.append(f"- missing mapped files: {len(missing_files)}")
    lines.append(f"- mapped but still planned: {len(planned_files)}")
    lines.append(f"- mapped but partial: {len(partial_files)}")
    lines.append(f"- new launcher notifications relative to blueprint manifest: {len(new_notifications)}")
    lines.append(f"- new RPC methods relative to blueprint manifest: {len(new_rpcs)}")
    lines.append("")

    if missing_files:
        lines.append("## Missing mapped files")
        for observed, destination in missing_files[:200]:
            lines.append(f"- `{observed}` -> `{destination}`")
        lines.append("")

    if planned_files:
        lines.append("## Existing files still marked as planned")
        for observed, destination in planned_files[:200]:
            lines.append(f"- `{observed}` -> `{destination}`")
        lines.append("")

    if partial_files:
        lines.append("## Existing files still marked as partial")
        for observed, destination in partial_files[:200]:
            lines.append(f"- `{observed}` -> `{destination}`")
        lines.append("")

    if new_notifications:
        lines.append("## New launcher notifications")
        for item in new_notifications:
            lines.append(f"- `{item}`")
        lines.append("")

    if new_rpcs:
        lines.append("## New RPC methods")
        for item in new_rpcs:
            lines.append(f"- `{item}`")
        lines.append("")

    lines.append("## High-priority features to review")
    for row in high_priority[:100]:
        lines.append(f"- `{row['feature']}` (`{row['replacement_module']}`)")
    lines.append("")

    output_text = "\n".join(lines)
    if args.output:
        args.output.write_text(output_text, encoding="utf-8")
        print(args.output)
    else:
        print(output_text)

if __name__ == "__main__":
    main()
