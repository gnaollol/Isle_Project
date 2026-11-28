//
//  AnimatedImage.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/19/26.
//

import SwiftUI
import AppKit

struct AnimatedImage: NSViewRepresentable{
    let image: NSImage?
    let isAnimating: Bool

    func makeNSView(context: Context) -> NSImageView {
        let view = NSImageView()
        view.imageScaling = .scaleProportionallyUpOrDown
        return view
    }
    
    func updateNSView(_ view: NSImageView, context: Context) {
        view.image = image
        view.animates = isAnimating && image != nil
    }
    
    func sizeThatFits(_ proposal: ProposedViewSize, nsView: NSImageView, context: Context) -> CGSize? {
        proposal.replacingUnspecifiedDimensions()
    }
}
