# Observation workbook template guide

The spreadsheet template for release observations lives at:

- `Data/Observation_Workbook_Template.csv`

Use one copy per observation session or release.

---

## 1. Purpose

The workbook turns screenshots and vague notes into structured evidence.

It should answer:

- what build was observed,
- on what machine,
- while doing what action,
- with what result,
- supported by which screenshot/log/trace.

---

## 2. Recommended workflow

1. Duplicate `Data/Observation_Workbook_Template.csv`.
2. Rename it for the session, for example:

   ```text
   2026-04-21_gemini-1.49.2.233_silicon-observation.csv
   ```

3. Open it in Numbers, Excel, or your spreadsheet tool of choice.
4. Fill the header/session rows first.
5. Add one row per feature/action/result.
6. Link every screenshot/video/log by filename.
7. Mark each row as:
   - PASS
   - FAIL
   - DIFFERENT
   - NOT TESTED
   - BLOCKED

---

## 3. Suggested column meanings

- `SessionID` — unique ID for the observation run
- `ObservedProduct` — `OfficialGemini` or `GeminiIntel`
- `ObservedVersion` — app/build version
- `HostMachine` — machine name/model
- `CPUArchitecture` — `arm64` or `x86_64`
- `macOSVersion` — exact OS version
- `FeatureArea` — windowing, settings, screen share, etc.
- `StepID` — internal test/checklist ID
- `Action` — what you did
- `Expected` — what you thought should happen
- `Observed` — what actually happened
- `Result` — PASS / FAIL / DIFFERENT / BLOCKED / NOT TESTED
- `ScreenshotFiles` — comma-separated filenames
- `RecordingFiles` — video filenames
- `LogFiles` — Console exports / text logs
- `TraceFiles` — Instruments traces or other artifacts
- `Notes` — anything important that future you will otherwise forget
- `ParityImpact` — none / low / medium / high
- `FollowUpNeeded` — yes / no

---

## 4. Good row examples

### Example 1 — official app mini chat baseline

- FeatureArea: `MiniChat`
- Action: `Pressed Option+Space`
- Expected: `Mini chat opens floating above current app`
- Observed: `Mini chat opened floating, focused input immediately`
- Result: `PASS`
- ScreenshotFiles: `GS-026_minichat-open.png`
- ParityImpact: `high`

### Example 2 — Intel blueprint send path

- FeatureArea: `ChatFlow`
- Action: `Launched with prefill text and pressed Send`
- Expected: `User message + assistant stub response`
- Observed: `Worked as expected`
- Result: `PASS`
- ScreenshotFiles: `GI-021_main-window-after-send.png`
- ParityImpact: `medium`

---

## 5. What counts as a high-parity-impact finding

Mark `ParityImpact = high` when the observation affects:

- main launch behavior
- mini chat behavior
- shortcut behavior
- permissions flow
- browser companion behavior
- screen share / screenshot behavior
- visible settings/navigation model
- Gemini Live entry/exit behavior

---

## 6. When to open a follow-up task

Set `FollowUpNeeded = yes` when:

- the official app added a new visible feature,
- a route or settings screen changed,
- shortcut behavior changed,
- permission text changed,
- a workflow broke in the Intel blueprint,
- you are not sure whether a difference is intentional.

---

## 7. Best practice

Fill the workbook during the session, not later.

Small details disappear quickly:

- button wording
- whether a prompt came before or after a route load
- exact order of permission prompts
- whether mini chat floated or docked
- whether the app focused itself automatically
