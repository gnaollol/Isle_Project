//
//  AppDelegate.swift
//  MyApp
//
//  Created by Gian Lardizabal on 10/26/26.
//
import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var panel: NotchPanel?
    private let music = MusicController()
    private let calendar = CalendarService()
    private let notepad = NotesStore()
    let stickers = StickerStore()
    let appearance = AppearanceStore()
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        music.refresh()
        calendar.reload()
        
        setupPanel()

        NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in self?.setupPanel() }
    }

    func applicationWillTerminate(_ notification: Notification) {
        music.shutdown()
    }
    
    private func setupPanel() {
        panel?.close()
        
        guard let screen = NSScreen.screens.first(where: { $0.safeAreaInsets.top > 0})
                
                ?? NSScreen.main else { return }
        
        panel = NotchPanel(screen: screen, music: music, calendar: calendar, notepad: notepad, stickers: stickers, appearance: appearance)
        panel?.orderFrontRegardless()
    }
}
