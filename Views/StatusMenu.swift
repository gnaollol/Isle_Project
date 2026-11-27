//
//  StatusMenu.swift
//  MyApp
//
//  Created by Gian Lardizabal on 10/26/26.
//
import SwiftUI
import AppKit


struct StatusMenu: View {
    @Environment(\.openSettings) private var openSettings
    
    var body: some View {
        Button("Settings") {
            showSettings()
        }
        .keyboardShortcut(",")
        Divider()
        
        Button("Quit App"){
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q")
        
    }

    private func showSettings() {
        DispatchQueue.main.async {
            NSApp.activate(ignoringOtherApps: true)
            openSettings()

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                guard let window = NSApp.windows.first(where: {
                    $0.identifier?.rawValue == "com_apple_SwiftUI_Settings_window"
                        || $0.title.localizedCaseInsensitiveContains("settings")
                }) else { return }
                window.makeKeyAndOrderFront(nil)
                window.orderFrontRegardless()
            }
        }
    }
}
