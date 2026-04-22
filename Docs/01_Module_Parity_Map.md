
# Module parity map

This blueprint preserves the recovered Gemini macOS module boundaries as closely as possible while keeping the implementation clean-room.

## Target split

| Observed area | Replacement target | Notes |
|---|---|---|
| `MacApplication/*` | `GeminiIntel` | Main LSUIElement shell, windows, views, services |
| `MacApplication/GeminiAppLauncher/*` | `GeminiIntelLauncher` | Helper/login-item/shortcut target |
| replacement-only shared glue | `Sources/Shared/*` | Clean-room types for routes, notifications, RPC models, placeholders, and mini-window support |

## Status summary

- observed source paths: **106**
- implemented observed files: **49**
- partial observed files: **1**
- planned observed files: **56**

## High-level architecture

```mermaid
flowchart LR
    Launcher["GeminiIntelLauncher\nGlobalHotKeyManager + OptionDoubleTapMonitor"]
    IPC["DistributedNotificationCenter\n.launcher.*"]
    App["GeminiIntel\nAppDelegate + AppMenu"]
    WM["WindowManager"]
    Full["OmnichatWindow"]
    Mini["MinichatWindow"]
    Web["WKWebView Host"]
    State["AppState + ChatStore"]
    RPC["RobinChatServiceImpl\n29 typed methods"]
    Perms["PermissionsServiceImpl"]

    Launcher --> IPC --> App --> WM
    WM --> Full
    WM --> Mini
    Full --> Web
    Mini --> Web
    App --> State
    App --> RPC
    App --> Perms
```

## Mapping rule

- if observed path starts with `googlemac/Janus/MacApplication/GeminiAppLauncher/`
  - map to `Sources/GeminiIntelLauncher/<rest>`
- otherwise
  - map to `Sources/GeminiIntelApp/<rest after MacApplication/>`

## Concrete anchors currently implemented

- `Sources/GeminiIntelApp/AppDelegate.swift`
- `Sources/GeminiIntelApp/Components/MainMenu/AppMenu.swift`
- `Sources/GeminiIntelApp/Components/Windows/WindowManager.swift`
- `Sources/GeminiIntelApp/Components/Windows/OmnichatWindow.swift`
- `Sources/GeminiIntelApp/Components/Chat/ChatContentView.swift`
- `Sources/GeminiIntelApp/Components/Markdown/WebView.swift`
- `Sources/GeminiIntelApp/ViewModel/ChatViewModel.swift`
- `Sources/GeminiIntelApp/Services/ChatService/Implementation/RobinChatServiceImpl.swift`
- `Sources/GeminiIntelLauncher/LauncherAppDelegate.swift`
- `Sources/GeminiIntelLauncher/GlobalHotKeyManager.swift`
- `Sources/GeminiIntelLauncher/OptionDoubleTapMonitor.swift`
- `Sources/GeminiIntelLauncher/GUIAppController.swift`

For the complete file-level map, see `Data/observed_to_blueprint_path_map.csv`.
