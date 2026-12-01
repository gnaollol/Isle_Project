//
//  IslandState.swift
//  MyApp
//
//  Created by Gian Lardizabal on 10/26/26.
//

import SwiftUI
enum IslandPage: Int, CaseIterable{
    case music
    case calendar
    case notepad
    
    var icon: String{
        switch self{
        case .music: "music.note"
        case .calendar: "calendar"
        case .notepad: "pencil.and.ellipsis.rectangle"
        }
    }
}

@Observable
final class IslandState {
    var isExpanded = false
    var isHovering = false
    var page: IslandPage = .music
    var pageDragOffset: CGFloat = 0

    let closedSize: CGSize
    let music: MusicController
    let stickers: StickerStore
    let appearance: AppearanceStore

    init(notchSize: CGSize, music: MusicController, stickers: StickerStore, appearance: AppearanceStore) {
        closedSize = notchSize
        self.music = music
        self.stickers = stickers
        self.appearance = appearance
    }
    
    var usesPill: Bool {
        appearance.usesPill
    }

    let expandedSize = CGSize(width: 420, height: 230)

    var bottomRadius: CGFloat {
        isExpanded ? 28 : 10
    }

    var topRadius: CGFloat {
        isExpanded ? 14 : 6
    }

    var topOffset: CGFloat {
        guard usesPill, !isExpanded, !showsActivity, !showsStickers else { return 0 }
        return isHovering ? 4 : 0
    }

    var showsActivity: Bool {
        music.isPlaying && music.title != nil
        
    }
    
    var showsStickers: Bool{
        stickers.hasStickers && stickers.isEnabled && !showsActivity
    }

    var compactSize: CGSize {
        let wing = closedSize.height + 6
        return CGSize(width: closedSize.width + wing * 2, height: closedSize.height)
    }
    
    var cornerRadius: CGFloat{
        isExpanded ? 40 : currentSize.height / 2
    }
    
    var currentSize: CGSize {
        if isExpanded { return expandedSize }
        if showsActivity || showsStickers { return compactSize }
        return closedSize
    }
    
}
