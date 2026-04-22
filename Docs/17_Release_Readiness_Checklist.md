# Release readiness checklist

Use this checklist before declaring a GeminiIntel build ready for handoff, packaging, or wider internal testing.

---

## 1. Build system readiness

Confirm all are true:

- [ ] `project.yml` reflects the intended targets
- [ ] `xcodegen generate` succeeds
- [ ] `GeminiIntelBlueprint.xcodeproj` opens cleanly
- [ ] Signing is configured for app and launcher
- [ ] Debug build succeeds without local file hacks
- [ ] Archive succeeds

---

## 2. Automated test readiness

Confirm all are true:

- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Launcher unit tests pass
- [ ] UI tests pass
- [ ] Result bundles are saved and reviewable
- [ ] No test is being silently skipped without an explicit reason

---

## 3. Manual smoke readiness

Confirm all are true:

- [ ] Main window opens
- [ ] Mini chat opens
- [ ] Send flow works in the stub implementation
- [ ] Model selector works
- [ ] Temporary toggle works
- [ ] Browser-context persistence path works
- [ ] Accessibility flow is understood/tested
- [ ] Screen-capture flow is understood/tested
- [ ] Launcher/helper path is understood/tested

---

## 4. Observation parity readiness

Confirm all are true:

- [ ] The latest official Gemini release has been observed on Apple Silicon
- [ ] Observation workbook is filled
- [ ] Screenshot shot list was followed
- [ ] New or changed features are listed
- [ ] New routes/settings/prompts have been mapped
- [ ] Known parity gaps are documented

---

## 5. Artifact readiness

Confirm all are true:

- [ ] Build logs saved
- [ ] `.xcresult` bundles saved
- [ ] staged `.app` path saved
- [ ] archive path saved
- [ ] screenshots saved
- [ ] recordings saved
- [ ] Console exports saved where relevant
- [ ] Instruments traces saved where relevant

---

## 6. Documentation readiness

Confirm all are true:

- [ ] README reflects the current state of the repository
- [ ] setup guide still matches current workflow
- [ ] test strategy still matches current automation
- [ ] manual smoke checklist still matches current UI
- [ ] update workflow still matches current RE-kit process

---

## 7. Known-gaps discipline

Before release, confirm:

- [ ] every known gap is documented,
- [ ] every major missing feature has an owner or explicit defer decision,
- [ ] no silent regressions are being mistaken for “future work”.

---

## 8. Release recommendation

Mark one:

- [ ] Ready
- [ ] Ready with documented gaps
- [ ] Not ready
- [ ] Blocked

Release notes / decision summary:

- 
- 
- 
