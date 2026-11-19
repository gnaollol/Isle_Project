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

    var body: some View {
        let side = height - 6

        HStack(spacing: 0) {
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.yellow)
                .frame(width: side, height: side)

            Spacer(minLength: notchWidth)

            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.yellow)
                .frame(width: side, height: side)
        }
        .padding(.horizontal, 8)
    }
}
