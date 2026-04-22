
# Porting workflow

This is the working method for turning a newly observed Gemini release into an updated Intel-compatible clean-room port.

## 1. Extract the release surface

From the new bundle, regenerate a fresh RE kit that captures:

- source paths
- notification channels
- RPC methods
- routes/endpoints
- strings index
- file inventory / architectures

## 2. Diff the new RE kit

Compare the new release against the previous one. Focus on:

- new source paths
- renamed source paths
- new helper notifications
- new RPC methods
- new routes
- new entitlements / frameworks / helpers

## 3. Scaffold the delta

Use:

```bash
make scaffold RE_KIT=/path/to/Gemini_RE_Kit
```

That creates missing mirrored source files without touching stable ones.

## 4. Refresh the TODO report

Use:

```bash
make port-todo RE_KIT=/path/to/Gemini_RE_Kit
```

Review:

- missing mapped files
- files still only marked planned
- new notifications
- new RPC methods
- high-priority feature areas that changed

## 5. Port only the changed surface

Work from the top down:

1. launcher helper
2. app shell / window transitions
3. route host / web bridge
4. chat service / RPC surface
5. permissions / context capture
6. pickers / media / artifacts
7. diagnostics / updater

## 6. Record the implementation note beside the delta

For each new feature or file, capture:

- observed evidence
- mapped replacement path
- implemented / partial / planned status
- short reasoning note
- unresolved questions

## 7. Refresh the manifest and zip

Run:

```bash
make refresh-manifest
make zip
```

This keeps future diffs deterministic.
