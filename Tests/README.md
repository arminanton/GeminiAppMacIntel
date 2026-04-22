# Tests

This folder contains the automated test program for GeminiIntel Blueprint.

## Test bundles

- `GeminiIntelUnitTests` — fast logic and contract tests
- `GeminiIntelIntegrationTests` — workflow and file-system seam tests
- `GeminiIntelLauncherUnitTests` — launcher/shared-contract tests
- `GeminiIntelUITests` — app-launch and UI smoke tests

## Run from Terminal

```bash
make test-unit
make test-integration
make test-ui
```

or run everything:

```bash
bash Scripts/run_enterprise_validation.sh
```

## Notes

- UI tests require a logged-in macOS desktop session.
- The app now supports launch flags to make UI automation reliable:
  - `--ui-testing`
  - `--uitest-open-app`
  - `--uitest-open-minichat`
  - `--skip-startup-tasks`
  - `--prefill-text`
- Integration tests use controlled temporary directories where possible so they do not write into your real Chrome native-messaging folder or your normal browser-context store.
