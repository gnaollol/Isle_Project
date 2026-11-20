//
//  SettingsView.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/1/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct SettingsView: View {
    @AppStorage(SettingsKeys.useExtendedMediaSupport) private var isExtendedMediaEnabled = false
    @Bindable var stickers: StickerStore
    
    @State private var pickingSide: StickerSide?
    @State private var isPicking = false
    
    private func stickerRow(_ title: String, side: StickerSide) -> some View{
        HStack{
            Text(title)
            Spacer()
            if let image = stickers.image(for: side){
                Image(nsImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                Button("Remove") {
                    stickers.remove(side)
                }
            }
            Button("Choose"){
                pickingSide = side
                isPicking = true}
        }
    }
    
    var body: some View {
        Form {
            Section("Media") {
                Toggle("Extended Media Support", isOn: $isExtendedMediaEnabled)
                Text("Will look for a wider array of multimedia activity like podcasts or videos. (EXPERIMENTAL: May fail when Apple updates)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Section("GIFs") {
                stickerRow("Left", side: .left)
                stickerRow("Right", side: .right)
                Toggle("Show GIFs", isOn: $stickers.isEnabled)
                Slider(value: $stickers.scale, in: 0.3...1.0) {
                    Text("Size")
                }
            }
        }
        .formStyle(.grouped)
        .frame(width: 420)
        .fileImporter(
            isPresented: $isPicking,
            allowedContentTypes: [.image]
        ) { result in
            guard case .success(let url) = result,
                  let pickingSide else { return }
            stickers.setSticker(from: url, for: pickingSide)
        }
    }
    
}

#Preview {
    SettingsView(stickers: StickerStore())
}
