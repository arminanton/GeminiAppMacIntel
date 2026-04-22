
#!/usr/bin/env python3
from __future__ import annotations

import argparse
import re
import textwrap
from pathlib import Path

PREFIX = "googlemac/Janus/MacApplication/"

def map_source_path(src: str) -> tuple[str, str]:
    if not src.startswith(PREFIX):
        raise ValueError(f"Unexpected source path prefix: {src}")
    rel = src[len(PREFIX):]
    if rel.startswith("GeminiAppLauncher/"):
        return "GeminiIntelLauncher", rel[len("GeminiAppLauncher/"):]
    return "GeminiIntelApp", rel

def swift_identifier(name: str) -> str:
    if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", name):
        return name
    name = re.sub(r"[^A-Za-z0-9_]", "_", name)
    if not re.match(r"^[A-Za-z_]", name):
        name = "_" + name
    return name

def make_view_stub(observed_path: str, type_name: str) -> str:
    return textwrap.dedent(f"""
        import SwiftUI

        /// Clean-room parity stub.
        /// Observed source path: {observed_path}
        /// Status: planned
        struct {type_name}: View {{
            init() {{}}

            var body: some View {{
                GeminiIntelPlaceholderView(
                    title: "{type_name}",
                    subtitle: "Planned parity stub for {observed_path}"
                )
            }}
        }}
    """)

def make_viewmodel_stub(observed_path: str, type_name: str) -> str:
    return textwrap.dedent(f"""
        import Combine
        import Foundation

        /// Clean-room parity stub.
        /// Observed source path: {observed_path}
        /// Status: planned
        @MainActor
        final class {type_name}: ObservableObject {{
            @Published var statusNote: String = "planned"

            init() {{}}
        }}
    """)

def make_class_stub(observed_path: str, type_name: str) -> str:
    return textwrap.dedent(f"""
        import Foundation

        /// Clean-room parity stub.
        /// Observed source path: {observed_path}
        /// Status: planned
        final class {type_name} {{
            init() {{}}
        }}
    """)

def classify_stub(rel: str) -> tuple[str, str]:
    stem = Path(rel).stem
    type_name = swift_identifier(stem)
    if stem.endswith("View") or "/Components/" in "/" + rel and ("View" in stem or stem in {"Card", "RichImage", "RichVideo", "MediaPanel"}):
        return "view", type_name
    if "/ViewModel/" in "/" + rel or "ViewModel" in stem:
        return "viewmodel", type_name
    return "class", type_name

def main() -> None:
    parser = argparse.ArgumentParser(description="Create clean-room stub files from a Gemini RE kit source_paths.txt file.")
    parser.add_argument("--source-paths", required=True, type=Path)
    parser.add_argument("--blueprint-root", required=True, type=Path)
    args = parser.parse_args()

    created = 0
    skipped = 0
    for raw_line in args.source_paths.read_text(encoding="utf-8").splitlines():
        src = raw_line.strip()
        if not src:
            continue

        target, rel = map_source_path(src)
        destination = args.blueprint_root / "Sources" / target / rel
        destination.parent.mkdir(parents=True, exist_ok=True)

        if destination.exists():
            skipped += 1
            continue

        kind, type_name = classify_stub(rel)
        if kind == "view":
            content = make_view_stub(src, type_name)
        elif kind == "viewmodel":
            content = make_viewmodel_stub(src, type_name)
        else:
            content = make_class_stub(src, type_name)

        destination.write_text(content.rstrip() + "\n", encoding="utf-8")
        created += 1

    print(f"created={created}")
    print(f"skipped={skipped}")

if __name__ == "__main__":
    main()
