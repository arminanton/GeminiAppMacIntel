# Test strategy and quality gates

This document defines the test program for the GeminiIntel Blueprint.

It is written to answer four questions:

1. what should be tested,
2. how it should be tested,
3. which tests are automated vs manual,
4. what has to pass before we call a build “ready”.

---

## 1. Test philosophy

This project is not a simple utility. It sits at the intersection of:

- native macOS UI
- launcher/helper workflows
- WebKit-hosted content
- browser-companion seams
- screen capture
- accessibility
- permissions
- file persistence
- update-driven parity work

Because of that, “it builds on my machine” is not enough.

The quality bar for this repository is:

- **buildable**
- **repeatably testable**
- **traceable back to observed Gemini behavior**
- **safe to update when Google releases new versions**

---

## 2. Test layers

The project uses a layered test stack.

### Layer 0 — static mapping and source hygiene

Purpose:

- ensure the clean-room blueprint still matches the observed file-path surface,
- ensure scripts and manifests stay current,
- ensure source files parse.

Examples:

- source-path coverage validation
- manifest refresh
- source parsing checks
- delta reporting against a new RE kit

Primary tools:

- `Scripts/update_implementation_status.py`
- `Scripts/parse_swift_sources.py`
- RE-kit diff tooling

### Layer 1 — unit tests

Purpose:

- validate pure logic and stable contracts quickly,
- catch regressions without needing full UI launch.

Examples:

- routes
- manifest generation
- RPC surface names
- shortcut encoding
- notification-name stability
- consent-store behavior
- chat-store behavior

### Layer 2 — integration tests

Purpose:

- exercise actual workflow seams across classes,
- validate disk writes and cross-object interactions,
- catch regressions that unit tests miss.

Examples:

- browser-context persistence
- native messaging manifest installation
- chat send workflow through view model + service + store

### Layer 3 — UI automation

Purpose:

- prove the app launches,
- prove primary windows open,
- prove the chat flow is clickable from the outside,
- produce screenshots/recordings when UI automation fails.

Examples:

- open main window
- open mini chat
- verify headers and controls
- send a prefilled prompt in the stub workflow

### Layer 4 — manual smoke tests

Purpose:

- validate macOS behaviors that frequently depend on permissions or user session state,
- confirm human-perceived behavior.

Examples:

- permission prompts
- screen capture
- accessibility trust
- launcher/helper behavior
- browser companion behavior
- settings/navigation parity

### Layer 5 — parity observation against the official app

Purpose:

- decide whether the Intel implementation is sufficiently close to the official Gemini release,
- identify new product features and deltas.

Examples:

- Apple-silicon screenshot review
- route comparison
- feature comparison
- prompt/permission-flow comparison

---

## 3. Automated test targets in this repository

This pass adds four automated test bundles.

### `GeminiIntelUnitTests`

Covers:

- `AppRoute`
- `ChromeNativeMessagingManifest`
- `RobinRPCMethod`
- `ToolConsentStore`
- `ToolConsentKind`
- `AppModelPreset`
- `ChatStore`
- `ChatViewModel`

### `GeminiIntelIntegrationTests`

Covers:

- browser-context persistence on disk
- native messaging manifest installation into a controlled directory
- end-to-end debug stub chat flow

### `GeminiIntelLauncherUnitTests`

Covers:

- `ShortcutDescriptor`
- `LauncherNotification`

### `GeminiIntelUITests`

Covers:

- launching the main app window
- launching mini chat
- checking automation-friendly controls
- executing the debug stub send flow

---

## 4. Release quality gates

A build is **not ready** until all of the following are true.

### Gate A — project generation

Must pass:

- `xcodegen generate`
- no project-spec errors

### Gate B — build

Must pass:

- Debug build of `GeminiIntel`
- Debug build of `GeminiIntelLauncher`

### Gate C — automated tests

Must pass:

- unit tests
- integration tests
- UI tests

### Gate D — artifact creation

Must pass:

- archive succeeds
- staged app bundle can be copied from build output
- result bundles are saved

### Gate E — manual smoke tests

Must pass:

- main window
- mini chat
- send flow
- settings navigation
- screen capture permission flow
- accessibility permission flow
- launcher/helper behavior
- browser-context/manual evidence collection

### Gate F — parity review

Must pass:

- latest official Gemini release observed on Apple Silicon
- workbook filled
- screenshot set stored
- changed feature list reviewed
- required porting deltas either implemented or explicitly deferred

---

## 5. Pass / fail definitions

### Automated pass

A test passes only when:

- it completes without crash,
- it returns success in XCTest/xcodebuild,
- it produces the expected artifact or state change,
- it does not rely on silent ignored failures.

### Manual pass

A manual step passes only when:

- the expected UI or system result is visible,
- the result is documented in the workbook,
- supporting evidence exists where appropriate:
  - screenshot
  - video
  - log
  - trace

### Fail

Mark a test as failed when:

- the expected result does not occur,
- the app crashes or hangs,
- the behavior differs from the expected parity contract,
- the behavior is flaky or nondeterministic enough that confidence is low.

### Blocked

Use blocked only when an external factor prevents execution:

- missing Apple-silicon reference machine
- permission reset not available
- browser companion not installed
- feature hidden server-side
- account entitlement missing

---

## 6. Enterprise-grade test categories

The project should be evaluated in these categories.

### 6.1 Build and packaging

- project generation
- clean build
- incremental build
- archive
- staged app bundle copy

### 6.2 Application lifecycle

- app launch
- relaunch
- graceful quit
- repeated open/close cycles

### 6.3 Windowing and UI

- main window open
- mini chat open
- focus behavior
- resizing
- state restoration expectations
- control availability

### 6.4 Data and state

- chat store mutation
- route persistence
- selected model changes
- temporary chat toggle behavior
- browser context snapshot storage
- attachment display

### 6.5 System integrations

- accessibility trust prompt
- screen recording permission
- automation permission
- launcher notification handling
- manifest installation for browser companion

### 6.6 Regression against observed Gemini behavior

- settings screens still map
- main routes still map
- known feature names still map
- launcher patterns still map
- official screenshot set still aligns with blueprint expectations

---

## 7. When to run which tests

### Every source change

Run:

- unit tests
- affected integration tests

### Every branch before merge

Run:

- clean build
- all unit tests
- all integration tests
- UI tests

### Every release candidate

Run:

- full enterprise validation script
- manual smoke checklist
- Apple-silicon parity observation for changed areas

### Every time a new official Gemini build appears

Run:

- RE-kit diff workflow
- updated manual observation session
- regression review against screenshot/workbook evidence
- full validation stack after implementation changes

---

## 8. How to execute the full automated program

Single command:

```bash
bash Scripts/run_enterprise_validation.sh
```

This should be treated as the default pre-release automation run.

Expected artifacts:

- `Build/Results/unit-tests.xcresult`
- `Build/Results/integration-tests.xcresult`
- `Build/Results/ui-tests.xcresult`
- `Build/Archives/GeminiIntel.xcarchive`

---

## 9. Manual evidence requirements

Manual tests are only useful if evidence survives the session.

Minimum evidence per release candidate:

- full first-launch screen recording on Apple Silicon for the official app
- filled observation workbook
- screenshot set for all core screens
- Console logs for notable failures or permission events
- Instruments traces for changed major workflows
- screenshots of successful Intel build/test runs

---

## 10. Flaky-test policy

UI and system-integration tests can be flaky if they depend on:

- locked screens
- missing permissions
- network instability
- unexpected popups
- altered window focus

Flaky tests are not “good enough”.

When a test flakes:

1. reproduce it,
2. document frequency,
3. identify whether the test or the product is flaky,
4. stabilize with identifiers, launch flags, isolated state, or permission prep,
5. only then mark it healthy again.

---

## 11. Current implementation focus of the automated tests

The tests added in this pass are intentionally pragmatic.

They focus on:

- stable contracts that should not drift silently,
- workflow seams that matter for the app shell,
- UI execution paths that prove the app really launches and works in a basic sense.

They do **not** yet prove full parity for:

- live audio fidelity
- real browser extension traffic
- real Google backend responses
- all hidden settings routes
- all production update flows

Those remain partly manual/parity-observation territory until more local seams are implemented.

---

## 12. Related documents

- `Docs/11_Intel_Tahoe_Beginner_Setup_Guide.md`
- `Docs/12_Official_Gemini_Apple_Silicon_Observation_Playbook.md`
- `Docs/14_Manual_Smoke_Test_Checklist.md`
- `Docs/15_Screenshot_Shot_List.md`
- `Docs/17_Release_Readiness_Checklist.md`
- `Data/Test_Case_Catalog.csv`

---

## 13. Practical summary

If you need the shortest reliable answer:

- build must pass,
- all automated test bundles must pass,
- manual smoke must pass,
- Apple-silicon parity evidence must be current,
- only then should the build be treated as ready.
