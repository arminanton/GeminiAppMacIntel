# Screenshot shot list

This document tells you exactly which screenshots to capture when observing the official Gemini app on Apple Silicon and when validating the Intel blueprint.

Use a consistent naming convention so evidence is easy to diff across releases.

---

## Naming convention

### Official Gemini on Apple Silicon

Use:

```text
GS-###
```

Example:

```text
GS-001_install-source.png
GS-002_applications-folder.png
GS-003_first-launch-dialog.png
```

### GeminiIntel on Intel

Use:

```text
GI-###
```

Example:

```text
GI-001_generated-project.png
GI-002_signing-main-target.png
GI-003_main-window.png
```

---

## A. Official Gemini on Apple Silicon

### Environment shots

- `GS-000_about-this-mac.png`  
  About This Mac window

- `GS-001_sw-vers-terminal.png`  
  Terminal output of `sw_vers`

- `GS-002_uname-m-terminal.png`  
  Terminal output of `uname -m`

### Install / first-launch shots

- `GS-010_download-source.png`
- `GS-011_installer-or-zip.png`
- `GS-012_applications-folder-installed.png`
- `GS-013_first-launch-dialog.png`
- `GS-014_sign-in-start.png`
- `GS-015_sign-in-complete.png`
- `GS-016_terms-or-onboarding.png`
- `GS-017_first-stable-main-window.png`

### Core windowing shots

- `GS-020_main-window-idle.png`
- `GS-021_main-window-after-first-message.png`
- `GS-022_sidebar-or-history.png`
- `GS-023_header-toolbar-controls.png`
- `GS-024_model-picker.png`
- `GS-025_temporary-chat-toggle.png`
- `GS-026_minichat-open.png`
- `GS-027_minichat-focused.png`
- `GS-028_minichat-after-message.png`

### Launcher / shortcut shots

- `GS-030_menu-bar-icon.png`
- `GS-031_shortcut-behavior-result.png`
- `GS-032_open-app-from-shortcut.png`
- `GS-033_open-minichat-from-shortcut.png`
- `GS-034_open-with-screenshot-shortcut-result.png`

### Permission shots

- `GS-040_accessibility-prompt.png`
- `GS-041_accessibility-settings-entry.png`
- `GS-042_screen-recording-prompt.png`
- `GS-043_screen-recording-settings-entry.png`
- `GS-044_microphone-prompt.png`
- `GS-045_automation-prompt-or-settings.png`

### Screen/context/browser shots

- `GS-050_screenshot-attachment-created.png`
- `GS-051_window-share-picker.png`
- `GS-052_screen-share-running.png`
- `GS-053_browser-context-trigger.png`
- `GS-054_browser-context-result-in-app.png`
- `GS-055_extension-or-browser-settings.png`

### Settings and route shots

- `GS-060_settings-main.png`
- `GS-061_settings-general.png`
- `GS-062_settings-extensions.png`
- `GS-063_saved-info-or-sharing.png`
- `GS-064_updates-about-help.png`
- `GS-065_personalization-page.png`

### Pickers / media / artifacts shots

- `GS-070_drive-picker.png`
- `GS-071_photos-picker.png`
- `GS-072_notebooklm-picker.png`
- `GS-073_my-stuff-or-artifacts.png`
- `GS-074_generated-image-or-video.png`
- `GS-075_export-or-download-result.png`

### Gemini Live shots

- `GS-080_live-entry-point.png`
- `GS-081_live-session-started.png`
- `GS-082_live-voice-picker.png`
- `GS-083_live-with-screen-share.png`
- `GS-084_live-ended.png`

### Diagnostic shots

- `GS-090_console-relevant-log-view.png`
- `GS-091_web-inspector-if-available.png`
- `GS-092_instruments-network-timeline.png`

---

## B. GeminiIntel on Intel

### Setup shots

- `GI-001_xcode-version.png`
- `GI-002_xcodegen-version.png`
- `GI-003_generated-project.png`
- `GI-004_signing-main-target.png`
- `GI-005_signing-launcher-target.png`

### Build and test shots

- `GI-010_successful-build.png`
- `GI-011_unit-tests-pass.png`
- `GI-012_integration-tests-pass.png`
- `GI-013_ui-tests-pass.png`
- `GI-014_archive-success.png`

### Runtime shots

- `GI-020_main-window.png`
- `GI-021_main-window-after-send.png`
- `GI-022_minichat-window.png`
- `GI-023_model-selector.png`
- `GI-024_temporary-toggle.png`
- `GI-025_attachment-state.png`

### Permission and integration shots

- `GI-030_accessibility-permission-flow.png`
- `GI-031_screen-recording-permission-flow.png`
- `GI-032_browser-context-persistence.png`
- `GI-033_native-messaging-manifest-file.png`
- `GI-034_console-log-relevant-view.png`

---

## C. Minimum required screenshot sets per release

For the **official Gemini release**:

Minimum set:

- install/first launch
- main window idle
- mini chat
- at least one permission prompt
- settings main
- one browser/screen-context workflow
- one diagnostic shot from Console or Instruments

For the **Intel blueprint release candidate**:

Minimum set:

- successful build
- successful unit/integration/UI tests
- main window
- mini chat
- send flow
- one permission flow
- archive success

---

## D. When a screenshot is not enough

Use **screen recording** instead of still screenshots for:

- first launch / onboarding
- shortcut-triggered open behavior
- mini chat appear/disappear behavior
- screen-share start/stop behavior
- Gemini Live start/stop behavior
- any flaky or timing-sensitive UI bug

---

## E. Store screenshots next to workbook notes

Every screenshot should be referenced in your workbook:

- screenshot filename
- what it proves
- which feature it belongs to
- whether it is baseline or regression evidence
