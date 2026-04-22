
import AppKit
import Carbon
import Foundation

private var sharedHotKeyManager: GlobalHotKeyManager?

private func globalHotKeyCallback(
    nextHandler: EventHandlerCallRef?,
    theEvent: EventRef?,
    userData: UnsafeMutableRawPointer?
) -> OSStatus {
    guard let theEvent else { return noErr }

    var hotKeyID = EventHotKeyID()
    let status = GetEventParameter(
        theEvent,
        EventParamName(kEventParamDirectObject),
        EventParamType(typeEventHotKeyID),
        nil,
        MemoryLayout<EventHotKeyID>.size,
        nil,
        &hotKeyID
    )

    if status == noErr {
        sharedHotKeyManager?.invoke(identifier: hotKeyID.id)
    }

    return noErr
}

@MainActor
final class GlobalHotKeyManager {
    private var handlerRef: EventHandlerRef?
    private var hotKeyRefs: [UInt32: EventHotKeyRef?] = [:]
    private var closures: [UInt32: () -> Void] = [:]
    private var nextIdentifier: UInt32 = 1

    init() {
        sharedHotKeyManager = self
        installHandlerIfNeeded()
    }


    func register(_ descriptor: ShortcutDescriptor, handler: @escaping () -> Void) {
        let identifier = nextIdentifier
        nextIdentifier += 1

        var hotKeyID = EventHotKeyID(signature: OSType(0x47494E54), id: identifier)
        var hotKeyRef: EventHotKeyRef?

        RegisterEventHotKey(
            UInt32(descriptor.keyCode),
            descriptor.carbonModifiers,
            hotKeyID,
            GetApplicationEventTarget(),
            0,
            &hotKeyRef
        )

        hotKeyRefs[identifier] = hotKeyRef
        closures[identifier] = handler
    }

    func unregisterAll() {
        for ref in hotKeyRefs.values {
            if let ref {
                UnregisterEventHotKey(ref)
            }
        }
        hotKeyRefs.removeAll()
        closures.removeAll()
        if let handlerRef {
            RemoveEventHandler(handlerRef)
            self.handlerRef = nil
        }
    }

    fileprivate func invoke(identifier: UInt32) {
        closures[identifier]?()
    }

    private func installHandlerIfNeeded() {
        guard handlerRef == nil else { return }

        var eventSpec = EventTypeSpec(
            eventClass: OSType(kEventClassKeyboard),
            eventKind: UInt32(kEventHotKeyPressed)
        )

        InstallEventHandler(
            GetApplicationEventTarget(),
            globalHotKeyCallback,
            1,
            &eventSpec,
            nil,
            &handlerRef
        )
    }
}
