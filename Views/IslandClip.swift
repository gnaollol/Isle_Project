//
//  IslandClip.swift
//  Isle_Project
//

import SwiftUI

struct IslandClip: ViewModifier {
    let state: IslandState

    func body(content: Content) -> some View {
        if state.usesPill {
            let shape = RoundedRectangle(cornerRadius: state.cornerRadius, style: .continuous)
            content.clipShape(shape).contentShape(shape)
        } else {
            let shape = NotchShape(bottomRadius: state.bottomRadius, topRadius: state.topRadius)
            content.clipShape(shape).contentShape(shape)
        }
    }
}
