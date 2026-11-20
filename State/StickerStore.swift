//
//  StickerStore.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/19/26.
//

import AppKit
import Observation

@Observable
final class StickerStore {
    var isEnabled = UserDefaults.standard.bool(forKey: SettingsKeys.stickersEnabled){
        didSet{UserDefaults.standard.set(isEnabled, forKey: SettingsKeys.stickersEnabled)}
    }
    var scale = UserDefaults.standard.object(forKey: SettingsKeys.stickerScale) as? Double ?? 0.5 {
        didSet{UserDefaults.standard.set(scale, forKey: SettingsKeys.stickerScale)}
    }
}
    

