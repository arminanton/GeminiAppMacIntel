# GeminiIntel Blueprint

GeminiIntel Blueprint is a **clean-room, Intel-compatible replacement project** for the official Gemini macOS app.

The official Gemini app currently ships as an Apple-silicon-only macOS app, but the observable bundle surface shows a pattern that is feasible to mirror cleanly on Intel Macs: a native macOS shell, a launcher/helper, a `WKWebView`-hosted Gemini route layer, browser-companion seams, screen capture seams, accessibility seams, and local app state.

This repository is the result of turning that observation into a maintainable engineering workflow.

## The end goal

The goal is **not** to “convert” Google’s arm64 binary into x86_64. (because we do not have the source code)

The goal **is** to:

1. document the official app’s observable behavior and structure,
2. mirror its module boundaries and file layout in a clean-room implementation,
3. build an Intel-compatible replacement that follows the same overall product pattern,
4. keep the workflow repeatable so future official Gemini releases can be diffed and ported with less work.

## What this repository is

This repository is:

- a clean-room reimplementation blueprint,
- a reverse-engineering handoff package,
- a repeatable update workflow,
- a beginner-friendly build/test guide,
- a growing parity and QA program.

This repository is **not**:

- recovered proprietary Google source code,
- a binary patcher for the official Gemini app,
- a claim of byte-for-byte parity,
- a promise that every hidden backend behavior of the official app has been replicated.

## What we learned from the official Gemini bundle

Earlier investigation of the uploaded Gemini build indicated:

- the app is a native macOS application, not Electron,
- the main app and helper binaries are arm64-only,
- the app visibly uses `WKWebView` patterns,
- the bundle exposes browser companion/native messaging seams,
- the app exposes launcher/helper notification channels,
- the feature surface includes chat, mini chat, screen capture, accessibility context, browser context, media/tool pickers, and live-mode seams.

That is why the project is structured as a native macOS app plus helper, rather than an Electron port or runtime swap.

## How this implementation was achieved

The implementation was built in deliberate clean-room phases.

### Phase 1: unpack and inventory the official bundle

The uploaded bundle was unpacked and cataloged so we could answer basic questions first:

- what files exist,
- what architectures are present,
- what helpers and frameworks ship inside the app,
- whether the app is Electron, native AppKit/SwiftUI, or something else.

Output from that phase lives in the RE kit and feasibility material.

### Phase 2: recover the observable surface

The next step was not decompiling everything. It was identifying the **observable contract**:

- source-path breadcrumbs embedded in binaries/resources,
- route names,
- settings and feature names,
- launcher notification channels,
- RPC method names,
- browser companion/native messaging seams,
- permission seams,
- file/folder structure.

That gave us a map of what the app *appears* to do and where responsibilities likely live.

### Phase 3: build the reverse-engineering kit

The bundle map was turned into a reusable RE kit so the process could be repeated for later official releases.

The RE kit contains inventories, trees, strings, routes, notifications, RPC methods, and diff tooling.

### Phase 4: mirror the source-path layout

The next deliverable was a clean-room project whose file and folder boundaries match the observed source-path surface.

That gives us a predictable parity strategy:

- new observed file path appears in a future Gemini release,
- scaffold the matching file in the Intel blueprint,
- decide whether the change needs a new feature, a new stub, or only a documentation update.

### Phase 5: implement the shell spine

After the layout existed, the project grew actual implementation seams:

- app delegate,
- full window and mini chat window,
- menu bar shell,
- launcher/helper IPC,
- `WKWebView` route host,
- app state and chat store,
- browser context storage,
- screen capture,
- accessibility snapshotting,
- Gemini Live seams,
- permissions and startup plumbing.

### Phase 6: add repeatable QA and update workflows

This pass adds the missing operational layer:

- beginner-friendly Intel Tahoe setup instructions,
- Apple-silicon observation playbook for the official app,
- automated unit tests,
- automated integration tests,
- automated UI smoke tests,
- build/test/archive scripts,
- release readiness checklists.

## Repository layout

### `Sources/`

The implementation source tree.

Important top-level areas:

- `Sources/GeminiIntelApp` – the main macOS application
- `Sources/GeminiIntelLauncher` – the helper/launcher target
- `Sources/Shared` – shared route, model, manifest, notification, and utility code

### `Tests/`

Automated validation.

- `GeminiIntelUnitTests`
- `GeminiIntelIntegrationTests`
- `GeminiIntelLauncherUnitTests`
- `GeminiIntelUITests`

### `Docs/`

Human-facing project documentation.

Start with:

- `Docs/11_Intel_Tahoe_Beginner_Setup_Guide.md`
- `Docs/12_Official_Gemini_Apple_Silicon_Observation_Playbook.md`
- `Docs/13_Test_Strategy_and_Quality_Gates.md`
- `Docs/14_Manual_Smoke_Test_Checklist.md`
- `Docs/15_Screenshot_Shot_List.md`
- `Docs/17_Release_Readiness_Checklist.md`

### `Data/`

Machine-readable maps and templates.

Especially:

- `Data/blueprint_manifest.json`
- `Data/feature_parity.csv`
- `Data/notification_to_handler_map.csv`
- `Data/rpc_to_service_map.csv`
- `Data/Observation_Workbook_Template.csv`
- `Data/Test_Case_Catalog.csv`

### `Scripts/`

Repeatable helper scripts.

Especially:

- `Scripts/check_host_prereqs.sh`
- `Scripts/run_enterprise_validation.sh`
- `Scripts/stage_built_app.sh`
- `Scripts/scaffold_from_source_paths.py`
- `Scripts/generate_port_todo_from_rekit.py`

## Architecture in plain English

The simplest mental model is:

1. **Launcher/helper** listens for shortcuts and triggers.
2. **Main app** receives launcher notifications and decides whether to open full chat or mini chat.
3. **Window manager** constructs windows and routes state.
4. **View models** bind UI to services and local state.
5. **Services** provide feature-specific seams: chat, browser context, screen capture, accessibility, permissions, live-mode, pickers, etc.
6. **Shared support models** keep routes, manifests, RPC names, notification names, and stored data stable across targets.

## Build philosophy

The repository uses **XcodeGen** to generate the Xcode project from `project.yml`.

Why:

- the generated project stays reproducible,
- new targets/tests can be added in source control without hand-editing `.pbxproj`,
- future source-path additions can be scaffolded and included with less drift.

## Quick start

### 1. Prepare your Intel Tahoe Mac

Follow:

- `Docs/11_Intel_Tahoe_Beginner_Setup_Guide.md`

### 2. Generate the Xcode project

```bash
xcodegen generate
```

or:

```bash
make bootstrap
```

### 3. Open the generated project

```bash
open GeminiIntelBlueprint.xcodeproj
```

### 4. Set signing

In Xcode:

- select `GeminiIntel`,
- set your development team and bundle identifier,
- repeat for `GeminiIntelLauncher`,
- repeat for test bundles if Xcode asks.

### 5. Build

Use the `GeminiIntel` scheme in Debug.

### 6. Run automated validation

```bash
bash Scripts/run_enterprise_validation.sh
```

or step-by-step:

```bash
make build
make test-unit
make test-integration
make test-ui
make archive
```

## What the automated tests cover

The tests added in this pass intentionally span multiple layers.

### Unit tests

Fast tests for logic and stable contracts:

- routes,
- manifests,
- RPC surface names,
- consent models and persistence,
- shortcut encoding,
- launcher notification stability,
- chat store behavior.

### Integration tests

Higher-fidelity tests that exercise real workflows:

- browser-context persistence to disk,
- native messaging manifest installation,
- chat workflow behavior through the view-model/service/store stack.

### UI tests

Basic app execution smoke tests:

- launch the main window,
- verify key controls exist,
- launch mini chat,
- trigger a chat send path in the debug stub flow.

### Manual smoke tests

Human validation for the things that usually need permissions or OS integration:

- screen capture,
- accessibility context,
- launcher behavior,
- app/window behavior,
- browser companion flow,
- permissions prompts,
- logs and artifacts.

## How to compare against the official app

Use the Apple-silicon observation workflow:

- `Docs/12_Official_Gemini_Apple_Silicon_Observation_Playbook.md`
- `Docs/15_Screenshot_Shot_List.md`
- `Data/Observation_Workbook_Template.csv`

That gives you a structured way to observe the official Gemini app on Apple Silicon, then compare the Intel blueprint against those observations.

## Update workflow when Google releases a new Gemini build

The long-term maintenance workflow is:

1. acquire the new official Gemini build,
2. unpack it,
3. regenerate the RE kit,
4. diff the new RE kit against the previous one,
5. scaffold newly observed files and update mappings,
6. implement or stub the deltas,
7. run the full validation stack,
8. rerun the Apple-silicon observation playbook for changed features.

See also:

- `Docs/04_Update_Release_Workflow.md`
- `Docs/09_Runtime_Instrumentation_Checklist.md`

## Clean-room boundary

The project intentionally mirrors only the **observable contract**:

- file/folder layout,
- source-path surface,
- route surface,
- notification names,
- method names,
- feature boundaries,
- behavior observed during legitimate runtime inspection.

It does **not** copy recovered proprietary source implementation.

## Current status of this drop

This drop adds:

- a much fuller project README,
- Intel Tahoe setup and validation docs,
- Apple-silicon observation docs,
- a screenshot/evidence capture playbook,
- automated unit, integration, and UI test targets,
- test scripts and staging helpers,
- accessibility identifiers and launch flags to support UI automation,
- small testability improvements in storage and browser-service seams.

## Recommended working order for a new contributor

If you are new to the project, do this in order:

1. read this README,
2. read `Docs/11_Intel_Tahoe_Beginner_Setup_Guide.md`,
3. generate the project with XcodeGen,
4. make a successful local Debug build,
5. run unit tests,
6. run integration tests,
7. run UI tests,
8. complete the manual smoke checklist,
9. run the Apple-silicon observation playbook against the official Gemini app,
10. compare gaps and prioritize the next parity pass.

## Reference documentation used for the operational guides

The setup and observation guides in this repository were aligned to current public documentation such as:

- Apple Xcode support matrix
- Apple command-line tools documentation
- Apple Safari Web Inspector documentation
- Apple QuickTime/screen recording documentation
- Apple Console documentation
- Apple Privacy & Security permission documentation
- Google Gemini for macOS requirements/help pages
- XcodeGen project documentation
- Homebrew installation documentation

Those references are listed directly in the detailed docs where they matter operationally.

## Final note

The most important idea in this repository is repeatability.

A one-off port is fragile.
A mapped, documented, tested, clean-room workflow is maintainable.
