import AppKit

/// "Menu Bar Only": runs Loopbacker as an accessory app, with no Dock icon. macOS also drops
/// accessory apps from the app switcher and hides their menus, so anything needed to undo this
/// has to stay reachable from the menu bar panel.
@MainActor
enum MenuBarOnly {
    nonisolated static let enabledKey = "MenuBarOnly.isEnabled"

    static func applyStored() {
        let isEnabled = UserDefaults.standard.bool(forKey: enabledKey)
        NSApp.setActivationPolicy(isEnabled ? .accessory : .regular)
    }
}
