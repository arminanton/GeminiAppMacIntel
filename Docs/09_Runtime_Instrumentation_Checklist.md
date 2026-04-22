# Runtime instrumentation checklist

Static mapping gets you most of the way there. Runtime inspection tells you how the pieces actually cooperate.

Use this checklist when you have the official app running on Apple Silicon and want to mirror behavior without copying code.

## Windowing / launcher behavior

- verify full-window launch behavior
- verify mini-chat launch behavior
- verify screenshot shortcut behavior
- verify option-double-tap behavior
- verify login-item / relaunch behavior

## Web host behavior

- inspect the loaded `WKWebView` route
- capture any injected JavaScript bridge messages
- record message-handler names
- note route changes caused by settings or tool selection

## Browser companion behavior

- install the native messaging manifest
- inspect browser extension requests
- record request/response JSON shapes
- note whether context is tab-level, selection-level, or page-level

## Accessibility / context capture

- identify when AX trust is requested
- identify which focused element attributes matter most
- note whether the app reads selected text, window title, role, or full AX trees

## Live mode / media

- note microphone start/stop timing
- note voice output behavior
- note when screenshots are attached vs streamed
- note which menu or shortcut path enters live mode

## Logging / metrics

- note startup tasks
- note local cache files created at launch
- note when artifacts or exports are written
- note whether feature toggles persist in defaults, files, or both

## Output to preserve for the next release

Store these alongside the RE kit:

- screenshots of menus / windows
- route transitions
- notification names observed at runtime
- browser companion payload samples
- local file paths created by the app
- notes on any new permissions or prompts
