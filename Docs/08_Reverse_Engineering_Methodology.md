# Reverse-engineering methodology for future Gemini drops

This document is the repeatable static-analysis playbook for new Gemini macOS releases.

## Goal

Regenerate the same evidence set every time so that new bundle versions can be ported with small, auditable deltas.

## 1. Unpack the release

Inputs can be:

- `Gemini.app.zip`
- a raw `Gemini.app`
- a `.dmg` after manual extraction

Keep each release in its own dated folder.

## 2. Record bundle-level metadata

Capture these first because they tell you whether the release architecture or packaging changed:

- `Info.plist`
- helper app `Info.plist`
- bundled updater `Info.plist`
- executable architectures
- entitlements
- minimum system version
- update channel
- bundle version / short version

## 3. Extract the observable module surface

Regenerate the RE kit so you keep the same artifact set every release:

- `source_paths.txt`
- `notification_channels.txt`
- `rpc_methods.txt`
- `routes_and_endpoints.md`
- `strings_index.csv`
- `inventory.csv`
- `feature_matrix.csv`
- `logical_module_tree.txt`

## 4. Diff against the previous release

Treat the following changes as the most important:

### High priority

- new source paths
- new helper executables or frameworks
- new notification names
- new RPC methods
- route additions / removals
- new entitlements / permissions

### Medium priority

- renamed source paths
- string additions in existing modules
- new settings labels
- new picker or artifact terminology

### Low priority

- resource-only reshuffles
- version bumps without new symbols
- updater-only metadata changes

## 5. Classify every delta before coding

For each changed item, assign one of these buckets:

- **shell** — app lifecycle, status item, windows, settings
- **helper** — launcher, shortcuts, login item, notifications
- **web host** — routes, web bridge, browser context
- **services** — RPC surface, state, permissions, logging
- **media** — screenshots, photos, video, voice, live mode
- **data** — notebooks, artifacts, history, preferences

## 6. Port the delta into the blueprint

Only touch the files connected to the changed surface.

The ideal order is:

1. launcher/helper changes
2. window/menu changes
3. route/web bridge changes
4. RPC/service changes
5. permissions/context capture changes
6. picker/media/artifact changes
7. logging/updater changes

## 7. Refresh status and syntax-parse everything

Run:

```bash
python3 Scripts/update_implementation_status.py --blueprint-root .
python3 Scripts/parse_swift_sources.py --blueprint-root .
```

This keeps the source-coverage claim honest.

## 8. Only then update the manifest and zip

Run:

```bash
python3 Scripts/refresh_blueprint_manifest.py --re-kit /path/to/Gemini_RE_Kit --blueprint-root .
make zip
```

## 9. Keep an evidence note for each release

For every new Gemini version, write a short release note that answers:

- what changed at the bundle level
- what changed at the module level
- what changed in routes / RPC / notifications
- what was ported into the replacement
- what still needs runtime verification on macOS
