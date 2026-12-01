//
//  AppearanceStore.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 12/1/26
//

import Foundation
import Observation

@Observable
final class AppearanceStore {
    var usesPill = UserDefaults.standard.bool(forKey: SettingsKeys.usesPill) {
        didSet { UserDefaults.standard.set(usesPill, forKey: SettingsKeys.usesPill) }
    }
}
