# Intel Tahoe beginner setup guide

This guide is written for a **beginner** who wants to compile, run, test, and manually validate the GeminiIntel Blueprint on an **Intel Mac running macOS Tahoe**.

The guide assumes:

- you have admin access to the Mac,
- you can install Xcode and command-line tools,
- you are comfortable copying and pasting commands into Terminal,
- you want a predictable setup you can reuse every time the project changes.

---

## 1. What you are building

You are building two main app targets plus test targets:

- `GeminiIntel` — the main Intel-compatible replacement app
- `GeminiIntelLauncher` — the launcher/helper target
- `GeminiIntelUnitTests`
- `GeminiIntelIntegrationTests`
- `GeminiIntelLauncherUnitTests`
- `GeminiIntelUITests`

The repository uses **XcodeGen** to generate the Xcode project from `project.yml`.

---

## 2. Before you install anything

Do these first.

### 2.1 Create a clean working folder

Example:

```bash
mkdir -p ~/Projects/GeminiIntel
cd ~/Projects/GeminiIntel
```

### 2.2 Decide whether you want a clean test account

Recommended:

- use a separate macOS user account for development and testing,
- or at least use a separate browser profile and a separate `~/Projects` workspace.

Why:

- screen recording and accessibility permissions are sticky,
- browser-extension/native-messaging experiments are easier to manage in a dedicated user/profile,
- logs and screenshots stay cleaner.

### 2.3 Check your macOS version

Open Terminal and run:

```bash
sw_vers
```

Record the result in your notes.

Why this matters:
Apple’s Xcode support matrix changes over time. As of April 2026, Apple lists Xcode 26.4.1 as requiring **macOS Tahoe 26.2 or later**. If your Mac is on an older Tahoe build, either update macOS or choose a compatible Xcode version from Apple’s support matrix.

---

## 3. Install Xcode

### 3.1 Easiest path: App Store

1. Open the **App Store**.
2. Search for **Xcode**.
3. Install it.
4. When installation finishes, open Xcode once.
5. Accept the license and let it finish any first-launch setup.

### 3.2 Alternative path: Apple Developer downloads

If the App Store is not practical, you can download Xcode from Apple’s developer downloads/resources pages.

### 3.3 Verify Xcode is installed

In Terminal:

```bash
xcodebuild -version
```

You should see an Xcode version and a build version.

### 3.4 Point command-line tooling at Xcode

Sometimes `xcode-select` points to the wrong developer directory. Set it explicitly:

```bash
sudo xcode-select -switch /Applications/Xcode.app/Contents/Developer
```

Verify:

```bash
xcode-select -p
```

Expected output:

```text
/Applications/Xcode.app/Contents/Developer
```

---

## 4. Install Command Line Tools

There are two common ways.

### 4.1 Terminal prompt installer

```bash
xcode-select --install
```

Follow the macOS installer prompts.

### 4.2 Manual installer package

Apple also provides Command Line Tools packages on the developer downloads/resources pages.

### 4.3 Verify the toolchain

Run:

```bash
swift --version
clang --version
git --version
python3 --version
```

You do not need perfect version matching with the original environment. You do need a healthy toolchain.

---

## 5. Install Homebrew

Homebrew is optional, but strongly recommended because it is the easiest way to install **XcodeGen** and other helper tools.

### 5.1 Install Homebrew

Follow the official Homebrew installation instructions.

### 5.2 Verify Homebrew

```bash
brew --version
brew doctor
```

If `brew doctor` shows warnings, do not panic. Read them. Fix the serious ones first.

---

## 6. Install XcodeGen

This project is driven by `project.yml`, so you need XcodeGen.

### 6.1 Install it

```bash
brew install xcodegen
```

### 6.2 Verify it

```bash
xcodegen --version
```

The project spec currently declares:

```yaml
minimumXcodeGenVersion: 2.39.0
```

So your installed version should be **2.39.0 or newer**.

---

## 7. Put the repository on disk

If you already have the project folder, place it somewhere stable, for example:

```text
~/Projects/GeminiIntel/Gemini_Intel_Blueprint_Completed
```

Change into the project root:

```bash
cd ~/Projects/GeminiIntel/Gemini_Intel_Blueprint_Completed
```

Verify the important files exist:

```bash
ls
```

You should see at least:

- `project.yml`
- `Makefile`
- `Sources/`
- `Tests/`
- `Docs/`
- `Scripts/`

---

## 8. Run the preflight checker

Before opening Xcode, run the repository preflight check:

```bash
bash Scripts/check_host_prereqs.sh
```

What it checks:

- machine architecture
- macOS version
- `xcodebuild`
- `swift`
- `xcodegen`
- `python3`
- active `xcode-select` path

If this script reports a missing tool, fix that first.

---

## 9. Generate the Xcode project

Run:

```bash
xcodegen generate
```

or:

```bash
make bootstrap
```

Expected result: a new file appears in the project root:

```text
GeminiIntelBlueprint.xcodeproj
```

Open it:

```bash
open GeminiIntelBlueprint.xcodeproj
```

---

## 10. Configure signing in Xcode

This is the step beginners most often miss.

### 10.1 Open the project navigator

In Xcode, click the blue project icon.

### 10.2 Configure the main app target

1. Select the `GeminiIntel` target.
2. Open **Signing & Capabilities**.
3. Choose your **Team**.
4. Change the bundle identifier to something you control, for example:

   ```text
   com.yourname.GeminiIntel
   ```

### 10.3 Configure the launcher target

Repeat the same process for `GeminiIntelLauncher`, for example:

```text
com.yourname.GeminiIntel.launcher
```

### 10.4 Configure test bundles if prompted

Xcode may ask to sign test bundles too. If it does, let Xcode manage signing automatically.

### 10.5 Do not over-optimize this step

You do **not** need distribution signing or notarization just to run local Debug builds.

---

## 11. Build the project for the first time

In Xcode:

1. choose the **GeminiIntel** scheme,
2. choose **My Mac** as the destination,
3. press **Command-B** to build.

Or from Terminal:

```bash
xcodebuild -project GeminiIntelBlueprint.xcodeproj -scheme GeminiIntel -configuration Debug -destination 'platform=macOS' build
```

If the build fails:

- read the first real error, not the hundred follow-on errors,
- fix signing first,
- then missing files,
- then syntax/build setting errors.

---

## 12. Run the app for the first time

In Xcode:

1. choose the **GeminiIntel** scheme,
2. press **Command-R**.

For UI-test-friendly launching from Terminal, you can also use launch flags:

```bash
open -n Build/Staged/GeminiIntel.app --args --ui-testing --uitest-open-app --prefill-text "Hello from launch"
```

Important launch flags added in this pass:

- `--show-on-launch`
- `--ui-testing`
- `--uitest-open-app`
- `--uitest-open-minichat`
- `--skip-startup-tasks`
- `--prefill-text "..."`

---

## 13. Understand the permissions you may need

Some workflows need macOS permissions.

### 13.1 Accessibility

Needed for accessibility-context capture.

Path:

- Apple menu
- **System Settings**
- **Privacy & Security**
- **Accessibility**

### 13.2 Screen & System Audio Recording

Needed for screenshot/screen-sharing flows.

Path:

- Apple menu
- **System Settings**
- **Privacy & Security**
- **Screen & System Audio Recording**

### 13.3 Automation

Needed if one app needs to control another app.

Path:

- Apple menu
- **System Settings**
- **Privacy & Security**
- **Automation**

### 13.4 Microphone / Camera

Needed for live-mode/audio or future camera flows.

Path:

- Apple menu
- **System Settings**
- **Privacy & Security**
- **Microphone**
- **Camera**

---

## 14. Run the automated tests

There are four layers.

### 14.1 Unit tests

In Terminal:

```bash
make test-unit
```

Or in Xcode:
select the scheme and run the unit test bundles.

### 14.2 Integration tests

```bash
make test-integration
```

### 14.3 UI tests

UI tests need an interactive desktop session.

```bash
make test-ui
```

Notes:

- run them while logged into the desktop,
- do not lock the screen,
- do not switch fast-user sessions during the run,
- close unrelated floating windows if UI automation becomes flaky.

### 14.4 Full validation pipeline

```bash
bash Scripts/run_enterprise_validation.sh
```

This script:

- runs the prerequisite check,
- regenerates the Xcode project,
- builds the app,
- runs unit tests,
- runs integration tests,
- runs UI tests,
- archives the app.

---

## 15. Stage the built app bundle

After a successful build, you can stage a copy of the app bundle:

```bash
bash Scripts/stage_built_app.sh
```

By default it copies the built `GeminiIntel.app` into:

```text
Build/Staged/GeminiIntel.app
```

To auto-open it after staging:

```bash
OPEN_AFTER_STAGE=1 bash Scripts/stage_built_app.sh
```

---

## 16. Beginner smoke test checklist

Perform these in order the first time you get a clean build.

### Smoke test 1 — project generation

Command:

```bash
xcodegen generate
```

Pass if:

- `GeminiIntelBlueprint.xcodeproj` is created,
- no XcodeGen errors appear.

### Smoke test 2 — Debug build

Command:

```bash
make build
```

Pass if:

- both app targets build,
- no signing errors remain.

### Smoke test 3 — open full app window

Run the app with:

```bash
--ui-testing --uitest-open-app --prefill-text "Smoke Test Prompt"
```

Pass if:

- the main window opens,
- the header appears,
- the input composer contains the prefill text,
- the **Send** button is enabled.

### Smoke test 4 — send path

In the main window, press **Send**.

Pass if:

- a user message is added,
- an assistant stub response appears,
- the app does not hang,
- the input clears.

### Smoke test 5 — mini chat window

Run with:

```bash
--ui-testing --uitest-open-minichat --prefill-text "Mini prompt"
```

Pass if:

- the mini chat window opens,
- the mini header appears,
- the input is prefilled.

### Smoke test 6 — model selector and temporary toggle

In the main window:

- switch between **Fast**, **Pro**, and **Thinking**
- toggle temporary chat on and off

Pass if:

- controls exist,
- no crash occurs,
- state changes remain reflected in the UI.

### Smoke test 7 — browser manifest installation seam

Set a test binary path and start the app, or run a direct integration test.

Pass if:

- a native messaging manifest file is written,
- JSON is valid,
- the file contains the expected host name and allowed origins.

### Smoke test 8 — browser context storage

Use the integration test or manual store exercise.

Pass if:

- snapshots persist to disk,
- HTML dumps are written when supplied.

### Smoke test 9 — accessibility prompt

Exercise accessibility features.

Pass if:

- the app can request trust,
- macOS shows the expected permission flow,
- once allowed, a focused-element snapshot can be captured.

### Smoke test 10 — screen capture path

Exercise screenshot capture.

Pass if:

- macOS prompts for permission if needed,
- capture files are written,
- the app remains responsive.

---

## 17. What to do when something fails

### Problem: `xcodegen: command not found`

Fix:

```bash
brew install xcodegen
```

### Problem: Xcode builds but tests fail to launch

Check:

- you are logged into the macOS desktop,
- UI tests are not running on a locked screen,
- signing is set,
- the scheme is `GeminiIntel`.

### Problem: permission prompts never appear

Check:

- whether the app already has a cached deny state,
- **System Settings > Privacy & Security**,
- remove the app entry and retry,
- or reset permissions in a controlled dev environment.

### Problem: screen capture tests fail

Check:

- screen-recording permission,
- whether another app is currently controlling or capturing the screen,
- whether you are running inside a remote/virtual session with unusual capture restrictions.

### Problem: launcher/helper behavior seems missing

Check:

- that you built the `GeminiIntelLauncher` target too,
- that the app is not skipping startup tasks in a mode where you expected them,
- that distributed notifications are arriving.

---

## 18. Recommended first-day workflow

If this is your first day on the project, do this exact sequence:

1. install Xcode,
2. install Command Line Tools,
3. install Homebrew,
4. install XcodeGen,
5. run `bash Scripts/check_host_prereqs.sh`,
6. run `xcodegen generate`,
7. open the project in Xcode,
8. fix signing,
9. build `GeminiIntel`,
10. run unit tests,
11. run integration tests,
12. run UI tests,
13. complete the manual smoke checklist,
14. only then move to parity work or feature work.

---

## 19. References for this guide

- Apple Xcode support matrix  
  https://developer.apple.com/support/xcode/

- Apple command-line tools documentation  
  https://developer.apple.com/documentation/xcode/command-line-tools  
  https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/

- Apple Xcode resources/downloads  
  https://developer.apple.com/xcode/resources/

- Homebrew installation documentation  
  https://docs.brew.sh/Installation  
  https://brew.sh/

- Homebrew Tahoe support announcement  
  https://brew.sh/2025/11/12/homebrew-5.0.0/

- XcodeGen repository and project-spec documentation  
  https://github.com/yonaskolb/XcodeGen  
  https://github.com/yonaskolb/XcodeGen/blob/master/Docs/ProjectSpec.md

- Apple screen/audio recording privacy settings  
  https://support.apple.com/guide/mac-help/control-access-screen-system-audio-recording-mchld6aa7d23/mac

- Apple accessibility permission settings  
  https://support.apple.com/guide/mac-help/allow-accessibility-apps-to-access-your-mac-mh43185/mac

- Apple automation permission settings  
  https://support.apple.com/guide/mac-help/allow-apps-to-control-other-apps-on-mac-mchl07817563/mac

---

## 20. Suggested evidence to save after finishing this guide

Save these artifacts for your own records:

- screenshot of `xcodebuild -version`
- screenshot of `xcodegen --version`
- screenshot of the generated project in Xcode
- screenshot of Signing & Capabilities for both app targets
- the first successful build log
- the first successful test run `.xcresult`
- the first staged app bundle path
