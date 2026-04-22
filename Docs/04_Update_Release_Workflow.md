
# Update release workflow

This project is designed to absorb future Gemini releases with the same process every time.

## Step 1 — unpack and map the new release

Use the RE kit tools:

```bash
python3 Gemini_RE_Kit/tools/extract_gemini_bundle_map.py /path/to/NewGemini.app.zip
```

## Step 2 — diff old and new RE kits

```bash
python3 Gemini_RE_Kit/tools/diff_gemini_bundle_maps.py old_manifest.json new_manifest.json
```

Review deltas in:

- source path count
- notification channels
- RPC methods
- routes and endpoints
- feature matrix rows
- architectures / entitlements / helper structure

## Step 3 — scaffold new mirrored source files

```bash
python3 Scripts/scaffold_from_source_paths.py       --source-paths /path/to/new_RE_Kit/source_paths.txt       --blueprint-root .
```

## Step 4 — generate the delta report

```bash
python3 Scripts/generate_port_todo_from_rekit.py       --re-kit /path/to/new_RE_Kit       --blueprint-root .       --output ./Docs/latest_delta_report.md
```

## Step 5 — refresh the blueprint manifest

```bash
python3 Scripts/refresh_blueprint_manifest.py       --re-kit /path/to/new_RE_Kit       --blueprint-root .
```

## Step 6 — update the CSV maps

Refresh:

- `Data/blueprint_manifest.json`
- `Data/observed_to_blueprint_path_map.csv`
- `Data/feature_parity.csv`
- `Data/rpc_to_service_map.csv`
- `Data/notification_to_handler_map.csv`

## Step 7 — port only the deltas

Do not rework stable modules unnecessarily.

Typical delta buckets:

- a new route
- a new helper notification
- a new RPC method
- a new picker surface
- a new menu/settings area
- a new permission or entitlement seam

## Step 8 — keep runtime notes

For every new feature, add:

- observed evidence
- replacement file path
- a short implementation note
- unresolved questions
