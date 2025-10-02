//
//  ClipboardManager.swift
//  ClipMaster
//
//  Created by David Ahn on 10/1/25.
//

import Foundation
import AppKit
import Combine

// This class will be responsible for all clipboard-related logic.
// It's an ObservableObject so that our SwiftUI views can react when its data changes.
class ClipboardManager: ObservableObject {

    // @Published is a property wrapper that announces when the property value changes.
    // Our UI will subscribe to this and update automatically.
    @Published var items: [String] = []

    // We use a timer to periodically check the clipboard.
    private var timer: Timer?
    // We store the last change count to avoid redundant work.
    private var lastChangeCount = 0

    init() {
        // Start monitoring the clipboard when an instance of this class is created.
        startMonitoring()
    }

    private func startMonitoring() {
        // We create a timer that fires every second.
        self.timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.checkClipboard()
        }
    }

    private func checkClipboard() {
        // NSPasteboard is the class that handles the system clipboard.
        let pasteboard = NSPasteboard.general
        
        // The changeCount increases every time the clipboard content changes.
        // We check if it's different from the last time we checked.
        if pasteboard.changeCount != lastChangeCount {
            
            // We're only interested in text content for now.
            if let newText = pasteboard.string(forType: .string) {
                
                // Make sure the new item isn't already the most recent one in our history.
                if items.first != newText {
                    // Add the new item to the beginning of our history array.
                    DispatchQueue.main.async {
                        self.items.insert(newText, at: 0)
                    }
                }
            }
            
            // Update the lastChangeCount to the current one.
            lastChangeCount = pasteboard.changeCount
        }
    }
    
    // This function will copy a given string back to the clipboard.
    func copyToClipboard(text: String) {
        let pasteboard = NSPasteboard.general
        // First, clear the existing contents.
        pasteboard.clearContents()
        // Then, write the new string to the clipboard.
        pasteboard.setString(text, forType: .string)
    }
}
