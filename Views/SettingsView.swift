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
    @Bindable var appearance: AppearanceStore
    
    @State private var pickingSide: StickerSide?
    @State private var isPicking = false
    @State private var errorMessage: String?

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
            Section("Island") {
                Toggle("Floating Pill", isOn: $appearance.usesPill)
                Text("Rounded shape, recommended for desktop use. IN PROGRESS! ")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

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
                Text("GIFS show when there is nothing playing in the background! ")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Slider(value: $stickers.scale, in: 0.3...1.0) {
                    Text("Size")
                }
                if let errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundStyle(.red)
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
            do {
                try stickers.setSticker(from: url, for: pickingSide)
                errorMessage = nil
            } catch StickerError.fileTooLarge {
                errorMessage = "That file is over 5 MB."
            } catch StickerError.tooManyPixels {
                errorMessage = "That image is bigger than 1024 × 1024 pixels."
            } catch {
                errorMessage = "That file isn't an image Isle can read."
            }
        }
    }
    
}

#Preview {
    SettingsView(stickers: StickerStore(), appearance: AppearanceStore())
}
