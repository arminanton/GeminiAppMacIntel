
#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

def main() -> None:
    parser = argparse.ArgumentParser(description="Install a Chrome native messaging manifest for GeminiIntel.")
    parser.add_argument("--template", required=True, type=Path)
    parser.add_argument("--binary-path", required=True)
    parser.add_argument("--extension-id", action="append", required=True, dest="extension_ids")
    parser.add_argument("--host-name", default="com.example.geminiintel.client")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    template = args.template.read_text(encoding="utf-8")
    allowed_origins = ",\n    ".join(f'"chrome-extension://{extension_id}/"' for extension_id in args.extension_ids)
    rendered = (
        template
        .replace("__HOST_NAME__", args.host_name)
        .replace("__BINARY_PATH__", args.binary_path)
        .replace('"__ALLOWED_ORIGIN__"', allowed_origins)
    )

    if args.output is None:
        output = Path.home() / "Library/Application Support/Google/Chrome/NativeMessagingHosts" / f"{args.host_name}.json"
    else:
        output = args.output

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(rendered, encoding="utf-8")
    print(output)

if __name__ == "__main__":
    main()
