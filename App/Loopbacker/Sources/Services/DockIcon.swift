import AppKit

/// "Hide Dock Icon": runs Loopbacker as a menu bar only (accessory) app. macOS also drops
/// accessory apps from the app switcher and hides their menus, so anything needed to undo this
/// has to stay reachable from the menu bar panel.
@MainActor
enum DockIcon {
    nonisolated static let hiddenKey = "DockIcon.isHidden"

    static func applyStored() {
        let isHidden = UserDefaults.standard.bool(forKey: hiddenKey)
        NSApp.setActivationPolicy(isHidden ? .accessory : .regular)
    }
}
