//
//  SettingsView.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/1/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage(SettingsKeys.useExtendedMediaSupport) private var isExtendedMediaEnabled = false
    @Bindable var stickers: StickerStore

    var body: some View {
        Form {
            Section("Media") {
                Toggle("Extended Media Support", isOn: $isExtendedMediaEnabled)
                Text("Will look for a wider array of multimedia activity like podcasts or videos. (EXPERIMENTAL: May fail when Apple updates)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Section("GIFs") {
                Toggle("Show GIFs", isOn: $stickers.isEnabled)
                Slider(value: $stickers.scale, in: 0.3...1.0) {
                    Text("Size")
                }
            }
        }
        .formStyle(.grouped)
        .frame(width: 420)
    }
}

#Preview {
    SettingsView(stickers: StickerStore())
}
