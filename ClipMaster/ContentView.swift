import SwiftUI

struct ContentView: View {
    // @StateObject creates and manages the instance of our ClipboardManager.
    // The view will own this object for its entire lifetime.
    @StateObject private var clipboardManager = ClipboardManager()

    var body: some View {
        // VStack arranges views vertically.
        VStack(spacing: 0) {
            Text("Clipboard History")
                .font(.headline)
                .padding()
            
            Divider()

            // If the history is empty, show a message.
            if clipboardManager.items.isEmpty {
                Text("Your clipboard history is empty.\nCopy some text to get started!")
                    .foregroundColor(.secondary)
                    .padding()
                    .multilineTextAlignment(.center)
            } else {
                // List is perfect for showing rows of data.
                List(clipboardManager.items, id: \.self) { item in
                    // We want each item to be a button.
                    Button(action: {
                        // When the button is clicked, copy the item back to the clipboard.
                        clipboardManager.copyToClipboard(text: item)
                        
                        // A nice-to-have: close the app window after selection.
                        // We can do this by terminating the app. A more advanced app
                        // would just hide the window.
                        NSApplication.shared.terminate(nil)
                        
                    }) {
                        // Show a snippet of the copied text.
                        // `lineLimit(1)` ensures it doesn't take up too much space.
                        Text(item)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(Rectangle()) // Makes the whole area tappable
                    }
                    .buttonStyle(PlainButtonStyle()) // Removes default button styling for a cleaner look
                }
            }
            
            Divider()
            
            // A button to quit the application.
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            .padding(10)
        }
        // Set a default size for our pop-up window.
        .frame(width: 300, height: 400)
    }
}
