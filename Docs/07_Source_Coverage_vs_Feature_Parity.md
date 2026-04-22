# Source coverage vs feature parity

This project now has **100% observed-source-path coverage** for the inspected Gemini bundle.

That means every observed source path from the reverse-engineered bundle now has a corresponding clean-room Swift file in the replacement tree, and those files contain real code rather than placeholder markers.

It does **not** mean the replacement is identical to Google’s internal implementation.

## What “implemented” means here

A file marked `implemented` means:

- the mirrored file exists
- it contains clean-room logic rather than a placeholder stub
- it parses successfully with `swiftc -frontend -parse`
- it is ready for local compile / refinement on macOS

## What it does not guarantee

A file marked `implemented` does **not** automatically imply:

- first-party network compatibility
- proprietary backend parity
- hidden private-framework behavior
- UX-perfect reproduction
- entitlement-complete shipping behavior

## Practical interpretation

Use the project in two layers:

1. **Source coverage layer** — all mirrored files exist and have clean-room logic.
2. **Runtime parity layer** — some modules are complete enough to use now, others are local approximations that need your compile/run testing on macOS.

## Runtime parity buckets

### Strongest parity today

- launcher helper
- global shortcuts
- menu bar shell
- full + mini chat window orchestration
- `WKWebView` route host
- local chat state
- observed RPC surface mapping
- native messaging manifest installation
- screenshot shortcut path

### Good local approximations

- Drive / Photos / NotebookLM pickers
- consent handling
- browser context storage
- artifact/media surfaces
- telemetry/logging seams
- live-mode orchestration seams
- accessibility polling
- auth refresh seams

### Still local-only or intentionally shallow

- proprietary backend auth/session behavior
- real first-party browser extension transport
- exact first-party screen-sharing/live-media UX
- Google-internal update, logging, and metrics behavior

## Why keep the distinction

This separation is what makes future Gemini updates manageable.

When a new release lands, the job is usually **delta porting**, not rebuilding the whole app again. With the file coverage already complete, future work should focus on:

- newly added source paths
- renamed modules
- changed notifications
- changed RPC methods
- changed routes / strings / permissions
- behavior differences discovered during runtime testing
