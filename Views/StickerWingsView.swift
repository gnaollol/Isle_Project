//
//  StickerWingsView.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/17/26.
//

import SwiftUI

struct StickerWingsView: View {
    let notchWidth: CGFloat
    let height: CGFloat
    let stickers: StickerStore
    
    
    @ViewBuilder
    private func sticker(_ image: NSImage?, side: CGFloat) -> some View {
        if let image {
            Image(nsImage: image)
                .resizable()
                .scaledToFit()
                .frame(width: side, height: side)
        } else {
            Color.clear.frame(width: side, height: side)
        }
    }

    var body: some View {
        let side = height - 6

        HStack(spacing: 0) {
            sticker(stickers.left, side: side)

            Spacer(minLength: notchWidth)

            sticker(stickers.right, side: side)
        }
        .padding(.horizontal, 8)
    }
}
