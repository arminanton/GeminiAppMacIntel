# Official Gemini on Apple Silicon observation playbook

This guide explains exactly how to observe, document, and preserve the behavior of the **official Gemini macOS app** running on an **Apple Silicon Mac** so the Intel blueprint can track it release after release.

The purpose of this guide is **behavior mapping**, not copying proprietary implementation.

---

## 1. Why this matters

Static reverse engineering gets you only part of the picture.

Runtime observation tells you:

- which routes are actually used,
- which prompts appear,
- when permissions are requested,
- what the launcher/helper actually does,
- how the mini chat behaves,
- what settings are visible,
- how browser context and screen sharing feel from a user point of view,
- what changed after a Gemini update.

If you repeat this guide for every official Gemini release, you will build a durable parity history.

---

## 2. What machine to use

Use an **Apple Silicon Mac**.

Google’s public Gemini macOS materials say the official app runs on **Apple Silicon**, requires **macOS 15.0 or later**, and Google’s support article also lists **8 GB RAM or more** and **at least 200 MB of free disk space**.

Even though the official app requirement says Sequoia 15.0 or later, using **macOS Tahoe on Apple Silicon** is a good observation environment because it is newer, current, and likely closest to the target runtime for new Gemini builds.

---

## 3. Ground rules

Follow these rules every time.

1. Use your **own** account and a machine you are authorized to test on.
2. Do not bypass system security controls.
3. Do not try to break TLS, pinning, or security boundaries unless you are explicitly authorized and know the legal/operational consequences.
4. Prefer **first-party Apple observation tools** first:
   - Screenshot / QuickTime
   - Console
   - Instruments
   - Safari Web Inspector (only if the app exposes inspectable content)
5. Store every observation with:
   - date
   - macOS version
   - Gemini app version
   - screenshot/video names
   - notes
   - whether the finding is confirmed or only suspected

---

## 4. Tools to have ready

Prepare these tools before you start the session.

### 4.1 Required

- **Screenshot app** or **QuickTime Player**
- **Console**
- **Safari** (for Web Inspector if available)
- **Xcode / Instruments**
- your observation workbook from `Data/Observation_Workbook_Template.csv`

### 4.2 Strongly recommended

- a second display or second Mac for note-taking
- a plain-text or Markdown note file for timestamped observations
- a dedicated folder for screenshots and recordings
- a dedicated browser profile for Gemini/Chrome-extension observation

### 4.3 Optional advanced tool

- **mitmproxy**

Use mitmproxy only if you understand exactly what you are doing, are authorized to do it, and are prepared for cases where TLS interception simply does not work or is inappropriate. For most parity work, Apple tools plus user-observable behavior are enough.

---

## 5. Prepare an evidence folder

Create a clean session folder before launching Gemini.

Example:

```text
~/Observations/Gemini/2026-04-21_gemini-1.49.2.233_tahoe26.x_silicon/
```

Inside it, create:

```text
Screenshots/
ScreenRecordings/
ConsoleLogs/
Instruments/
Notes/
Exports/
```

Suggested naming convention:

```text
GS-001_install-screen.png
GS-002_first-launch-prompt.png
GS-003_main-window-idle.png
GS-004_minichat-window.png
```

`GS` means “Gemini Silicon”.

---

## 6. Before you launch the official Gemini app

Record these facts first.

### 6.1 Machine and OS facts

Capture screenshots of:

- **About This Mac**
- `sw_vers`
- `uname -m`

Save them as:

- `GS-000_about-this-mac.png`
- `GS-000_terminal-sw-vers.png`

### 6.2 App version facts

Record:

- Gemini version
- bundle version
- update channel if visible
- installation source
- whether it was a clean install or update install

### 6.3 Permission state facts

Before launch, open **System Settings > Privacy & Security** and check whether Gemini already appears under:

- Accessibility
- Screen & System Audio Recording
- Automation
- Microphone
- Camera

Capture screenshots of the pre-launch state if this is a clean install run.

---

## 7. Record the first launch

Start a screen recording for the entire first-launch session.

Apple’s QuickTime Player can open screen recording via **File > New Screen Recording**, and on current macOS the Screenshot controls may appear as part of that workflow.

### 7.1 What to capture

Capture, in order:

1. Finder or DMG/ZIP location before install
2. drag/install step if relevant
3. app icon in Applications
4. first launch dialog
5. sign-in flow
6. any Terms of Service, onboarding, or permission prompts
7. first stable idle window

### 7.2 What to write down

For each step, note:

- exact prompt text
- button labels
- whether prompts are app-native, system-native, or web-rendered
- whether the flow returns to the same window or opens a browser
- whether the app launches as a regular window, floating mini chat, menu bar item, or all of the above

---

## 8. Observe the top-level product shape

Once the app is stable and signed in, answer these questions.

### 8.1 Windowing

- Is there a full main window?
- Is there a mini chat window?
- Is the mini chat floating?
- Does it remember size/position?
- Does it reopen at the same size and location?

### 8.2 Dock / menu bar / launcher

- Does the app appear in the Dock?
- Does it show a menu bar icon?
- Is there a login item or helper?
- Are there global shortcuts?
- Does **Option + Space** or similar still open the app?

### 8.3 Navigation model

- What happens when you click settings?
- Which pages look native and which pages look web-hosted?
- Do route transitions feel like in-app navigation or web navigation?

---

## 9. Use Console during the session

Open **Console** before repeating core workflows.

### 9.1 Suggested searches

Search by process name or keywords such as:

- `Gemini`
- `Google`
- `crashpad`
- `WebKit`
- `AX`
- `screen`
- `shortcut`
- `launcher`

### 9.2 What to look for

- startup messages
- helper/launcher activity
- permission failures
- screen-capture or accessibility errors
- WebKit loading errors
- update-related activity
- crash or hang symptoms

### 9.3 What to export

Export logs that correspond to:

- first launch
- first permission prompt
- shortcut invocation
- mini chat open
- screenshot/share action
- sign-in failures or unusual errors

---

## 10. Use Safari Web Inspector if available

This is **optional** and may not work.

Apple’s modern WebKit behavior means `WKWebView` content is inspectable only when the app makes it inspectable. Apple documents this with `WKWebView.isInspectable`. If the official Gemini app does **not** expose inspectable web content, record that as a finding and move on.

### 10.1 Enable the Develop menu

In Safari:

1. open **Settings**
2. open **Advanced**
3. enable **Show Develop menu in menu bar**

Then open Web Inspector from:

- **Develop > Show Web Inspector**

### 10.2 What to try

With Gemini open:

- look under the **Develop** menu for inspectable app/web content
- see whether the Gemini app exposes any WebKit content
- if yes, capture:
  - route URLs
  - console messages
  - network panels
  - message-handler names if visible
  - DOM structure for web-hosted screens

### 10.3 If it is not inspectable

Record:

- date/time
- app version
- macOS version
- “No inspectable WKWebView content exposed by app”
- screenshot of the Develop menu state if helpful

That is still useful evidence.

---

## 11. Use Instruments for runtime profiling

Instruments is the best Apple-first tool for runtime observation when Web Inspector is unavailable or insufficient.

### 11.1 Open Instruments

In Xcode:

- **Product > Profile**
- choose a suitable template, especially **Network**

### 11.2 What to capture

Focus on patterns, not secrets.

Capture:

- when the app performs startup requests
- what happens during route changes
- what happens when mini chat opens
- what happens when screen sharing starts
- what happens when browser context is attached
- what happens when Gemini Live starts/stops

### 11.3 What to document

- timestamps
- request bursts
- hostnames/domains
- whether new flows introduce new endpoints
- request count increases after a new feature

---

## 12. Recommended observation sequence

Follow this sequence every release.

### Sequence A — installation and first launch

Capture:

- installer/package source
- Applications folder result
- first launch
- onboarding
- sign-in
- first idle screen

### Sequence B — main window baseline

With the app idle:

- capture the main full window
- capture the sidebar or conversation list if present
- capture the top toolbar/header
- capture visible settings or model controls
- note exact labels and icons

### Sequence C — mini chat baseline

Open mini chat.

Capture:

- mini chat closed state
- mini chat open state
- mini chat with focus
- mini chat after sending a prompt
- whether it stays floating above other windows

### Sequence D — global launcher behavior

Test the official launch shortcuts.

Capture:

- shortcut used
- result
- whether the same shortcut toggles state or only opens
- whether a second shortcut exists for screenshot capture or mini chat

### Sequence E — permission flows

Trigger any feature that asks for:

- Accessibility
- Screen & System Audio Recording
- Microphone
- Camera
- Automation

Capture:

- the system permission dialog
- the in-app explanation text that led to it
- the state of Privacy & Security settings after granting

### Sequence F — screen share / screenshot workflows

Exercise every path you can find that attaches screen content.

Observe:

- whether it captures the full screen, single window, or selected area
- whether it creates an immediate attachment preview
- whether it asks for one-time or persistent permission
- whether the action opens the full app or mini chat
- whether the resulting prompt text is auto-filled

### Sequence G — browser context workflows

If Chrome/browser integration exists:

- install the companion if required
- trigger the browser-context path
- observe whether it sends:
  - current tab URL
  - selected text
  - page title
  - multiple tabs
  - page dump / structured content
- note exactly how the desktop app responds

### Sequence H — settings and routes

Open all visible settings screens and product pages.

Capture:

- settings landing page
- every tab/subpage
- model selection areas
- personalization pages
- extensions/browser pages
- saved info / sharing pages
- updates/about/help pages

Write down:

- route path if visible
- page title
- whether it feels web-hosted
- whether the back/forward behavior matches a browser or native settings pane

### Sequence I — artifacts / media / pickers

If visible in the build, test:

- Drive picker
- Photos picker
- NotebookLM picker
- generated images/videos
- export/download actions
- “My Stuff” / artifacts areas

Capture:

- entry point
- picker UI
- file type support
- post-attachment behavior
- local download location if exposed

### Sequence J — live mode

If Gemini Live is present:

- open Live
- start and stop voice input
- observe audio output
- observe screen-share interaction while Live is active
- observe any voice/voice-picker UI
- record whether the app remains in a separate window or overlays current UI

---

## 13. Exact things to observe and document

For every meaningful feature, record these categories.

### 13.1 Visual shape

- window title
- window size
- floating vs normal window
- toolbar items
- sidebar presence
- iconography
- button labels

### 13.2 Interaction model

- click path
- keyboard shortcut
- right-click or context menu behavior
- drag/drop support
- whether the app focuses itself automatically

### 13.3 State changes

- what changed in the UI
- whether the app created a draft prompt
- whether attachments appeared
- whether conversation history updated
- whether settings persisted after restart

### 13.4 File-system evidence

- new files created
- cache directories touched
- logs created
- downloads exported

### 13.5 System evidence

- Console logs
- permission state changes
- Instruments traces
- crash reports

---

## 14. Screenshots to take

Use the dedicated screenshot shot list:

- `Docs/15_Screenshot_Shot_List.md`

and log the filenames in:

- `Data/Observation_Workbook_Template.csv`

Minimum recommendation:

- one screenshot for every stable screen,
- one screenshot for every permission prompt,
- one screenshot for every settings screen,
- one screenshot for every new feature discovered,
- one screen recording for the entire install/first-launch session.

---

## 15. What to do after the session

Immediately after your session:

1. stop the screen recording,
2. export the relevant Console logs,
3. save Instruments traces,
4. rename screenshots into your standard naming convention,
5. fill the observation workbook while memory is fresh,
6. list any new routes, menus, prompts, or features not already in the blueprint,
7. mark each finding as:
   - confirmed
   - likely
   - needs follow-up

---

## 16. Suggested output from every release observation

After every new official Gemini release, you should be able to hand another engineer:

- the Gemini version/build observed,
- the macOS build used,
- the screenshot pack,
- the full first-launch recording,
- key Console log exports,
- key Instruments traces,
- the filled observation workbook,
- the list of changed routes/features/permissions,
- a shortlist of parity work to do in the Intel blueprint.

---

## 17. References for this guide

- Google Gemini for macOS landing page  
  https://gemini.google/mac/

- Google “Use the Gemini app on Mac” help page  
  https://support.google.com/gemini/answer/17011627?hl=en

- Apple QuickTime screen recording guide  
  https://support.apple.com/guide/quicktime-player/record-your-screen-qtp97b08e666/mac

- Apple screen-recording help article  
  https://support.apple.com/en-us/102618

- Apple Console User Guide  
  https://support.apple.com/guide/console/welcome/mac  
  https://support.apple.com/guide/console/log-messages-cnsl1012/mac

- Apple Safari Web Inspector docs  
  https://developer.apple.com/documentation/safari-developer-tools/web-inspector  
  https://developer.apple.com/documentation/safari-developer-tools/inspecting-safari-macos  
  https://developer.apple.com/documentation/webkit/wkwebview/isinspectable

- Apple Web Inspector setup archive page  
  https://developer.apple.com/library/archive/documentation/NetworkingInternetWeb/Conceptual/Web_Inspector_Tutorial/EnableWebInspector/EnableWebInspector.html

- Apple Instruments network documentation  
  https://developer.apple.com/documentation/foundation/analyzing-http-traffic-with-instruments  
  https://developer.apple.com/documentation/xcode/detecting-when-your-app-contacts-domains-that-may-be-profiling-users

- mitmproxy repository  
  https://github.com/mitmproxy/mitmproxy

---

## 18. Final advice

When in doubt, optimize for **repeatable evidence**.

A perfect theory with weak evidence is fragile.
A boring checklist with screenshots, logs, and timestamps is maintainable.
