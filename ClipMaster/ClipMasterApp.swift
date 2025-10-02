import SwiftUI

@main
struct ClipMasterApp: App {
    var body: some Scene {
        // MenuBarExtra is what places an icon and a view in the system menu bar.
        MenuBarExtra {
            // This is the view that will be displayed when the menu bar icon is clicked.
            ContentView()
        } label: {
            // This is the icon shown in the menu bar.
            // We're using a built-in SF Symbol. You can find others in the "SF Symbols" app.
            Image(systemName: "doc.on.clipboard.fill")
        }
        // This style makes it behave like a pop-up window rather than a traditional menu.
        .menuBarExtraStyle(.window)
    }
}
