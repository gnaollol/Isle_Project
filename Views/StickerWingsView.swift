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
    let isVisible: Bool
    

    var body: some View {
        let side = CGFloat(stickers.scale) * (height - 6)

        HStack(spacing: 0) {
            AnimatedImage(image: stickers.left, isAnimating: isVisible)
                .frame(width: side, height: side)

            Spacer(minLength: notchWidth)

            AnimatedImage(image: stickers.right, isAnimating: isVisible)
                .frame(width: side, height: side)
        }
        .padding(.horizontal, 8)
    }
}
