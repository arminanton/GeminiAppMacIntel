# Manual smoke test checklist

Use this checklist after:

- the project builds successfully,
- automated tests pass,
- you want a human confidence check before deeper parity work or release packaging.

Print this checklist or work through it alongside `Data/Test_Case_Catalog.csv`.

---

## 0. Test session metadata

Fill this in first.

- Date:
- Tester:
- Machine:
- CPU architecture:
- macOS version:
- Xcode version:
- GeminiIntel commit/hash:
- Build configuration:
- Bundle identifier:
- Was this a clean install? yes / no

---

## 1. Build and launch

### M-SMOKE-001 — Project generation

Action:

```bash
xcodegen generate
```

Pass if:

- the project generates cleanly,
- no spec errors appear.

Evidence:

- terminal screenshot or saved log

### M-SMOKE-002 — Clean build

Action:

- clean build folder
- build `GeminiIntel` scheme in Debug

Pass if:

- app and launcher targets build,
- no signing errors remain.

### M-SMOKE-003 — Main app launch

Action:

- run the app with `--ui-testing --uitest-open-app --prefill-text "Manual smoke"`

Pass if:

- the main window opens,
- the header is visible,
- the app becomes interactive.

### M-SMOKE-004 — Graceful quit

Action:

- quit the app normally

Pass if:

- the app exits without hang,
- no crash report appears.

---

## 2. Windowing and UI

### M-SMOKE-010 — Main window baseline

Check:

- title appears
- window can be moved
- window can be resized
- controls stay visible

### M-SMOKE-011 — Mini chat open

Action:

- run with `--ui-testing --uitest-open-minichat --prefill-text "Mini smoke"`

Pass if:

- mini chat window opens,
- it is usable,
- it does not immediately disappear.

### M-SMOKE-012 — Toggle between windows

Action:

- open full window
- open mini window
- switch focus between them

Pass if:

- no crash,
- state remains coherent.

### M-SMOKE-013 — Model selector

Action:

- click **Fast**
- click **Pro**
- click **Thinking**

Pass if:

- each control is clickable,
- selected state visibly changes,
- no crash occurs.

### M-SMOKE-014 — Temporary chat toggle

Action:

- toggle temporary chat on
- toggle temporary chat off

Pass if:

- the toggle works,
- no UI corruption occurs.

---

## 3. Composer and chat flow

### M-SMOKE-020 — Prefill text

Action:

- launch with `--prefill-text "Smoke prefill"`

Pass if:

- the text appears in the composer.

### M-SMOKE-021 — Send button enablement

Check:

- empty composer disables Send
- non-empty composer enables Send

### M-SMOKE-022 — Send stub message

Action:

- send a prompt

Pass if:

- user message appears,
- assistant stub response appears,
- composer clears,
- the app stays responsive.

### M-SMOKE-023 — Attachments label

Action:

- trigger an attachment-related flow or launch with a screenshot flow if available

Pass if:

- attachment information appears,
- no layout break occurs.

---

## 4. State and persistence

### M-SMOKE-030 — Route state

Action:

- navigate routes/settings where implemented

Pass if:

- route state changes do not crash,
- current route remains internally consistent.

### M-SMOKE-031 — Browser context persistence

Action:

- run the integration test or manual workflow that records browser context

Pass if:

- snapshot JSON is created,
- HTML dump files are created when provided.

### M-SMOKE-032 — Consent persistence

Action:

- change consent state in the app if surfaced
- relaunch app

Pass if:

- expected consent state persists.

---

## 5. System permissions

### M-SMOKE-040 — Accessibility permission request

Action:

- trigger an accessibility flow

Pass if:

- the app can request trust,
- macOS points you to Accessibility settings,
- after granting access the flow works or at least progresses.

### M-SMOKE-041 — Screen recording permission request

Action:

- trigger screenshot/screen-share flow

Pass if:

- macOS permission flow appears if not already granted,
- after granting, the app can capture without immediate failure.

### M-SMOKE-042 — Automation permission

Action:

- exercise any app-control workflow if present

Pass if:

- the permission path is understandable,
- no unexplained silent failure occurs.

---

## 6. Launcher/helper behavior

### M-SMOKE-050 — Launcher target builds

Pass if:

- `GeminiIntelLauncher` builds successfully.

### M-SMOKE-051 — Notification/open behavior

Action:

- exercise any launcher-driven open path available in the build

Pass if:

- the GUI app receives the action,
- expected window opens.

### M-SMOKE-052 — Shortcut behavior

Action:

- test the configured shortcut path if enabled in your local build

Pass if:

- the shortcut triggers the expected action,
- duplicate or stuck registrations do not occur.

---

## 7. Browser companion seam

### M-SMOKE-060 — Native messaging manifest write

Action:

- run the integration path that installs the manifest into a controlled directory

Pass if:

- JSON file is created,
- JSON is valid,
- allowed origins exist.

### M-SMOKE-061 — Browser context path

Action:

- exercise browser context storage path

Pass if:

- snapshots appear in local storage,
- selected text/title/URL are preserved as expected.

---

## 8. Logs and diagnostics

### M-SMOKE-070 — Console logs

Action:

- observe Console while launching and sending a message

Pass if:

- no obvious crash/fault loop appears,
- errors are understandable if present.

### M-SMOKE-071 — Crash-free repeat launch

Action:

- launch and quit 3 times

Pass if:

- no crash dialog,
- no persistent broken state.

---

## 9. Packaging

### M-SMOKE-080 — Archive

Action:

```bash
make archive
```

Pass if:

- archive succeeds,
- `.xcarchive` is created.

### M-SMOKE-081 — Stage built app

Action:

```bash
bash Scripts/stage_built_app.sh
```

Pass if:

- `Build/Staged/GeminiIntel.app` exists.

---

## 10. Overall manual result

Mark one:

- PASS
- PASS WITH KNOWN GAPS
- FAIL
- BLOCKED

If not PASS, list the blockers or failures here:

- 
- 
- 

---

## 11. Recommended evidence to attach

- build log screenshot
- main window screenshot
- mini chat screenshot
- send-flow screenshot
- permission prompt screenshots
- archive success screenshot
- staged app bundle screenshot/path
- Console export if any suspicious error occurred
