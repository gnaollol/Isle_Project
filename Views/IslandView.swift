//
//  Isle_Project.swift
//  MyApp
//
//  Created by Gian Lardizabal on 10/26/26.
//
import SwiftUI

struct IslandView: View {
    let state: IslandState
    let music: MusicController
    let calendar: CalendarService
    let notepad: NotesStore

    private var showsCompact: Bool {
        state.showsActivity && !state.isExpanded
        
    }
    
    private var isPeeking: Bool{
        state.isHovering && !state.isExpanded
    }

    private var showStickerWings: Bool {
        state.showsStickers && !state.isExpanded
    }

    var body: some View {
        VStack {
            ZStack(alignment: .top) {
                StickerWingsView(notchWidth: state.closedSize.width, height: state.closedSize.height, stickers: state.stickers, isVisible: showStickerWings)
                    .frame(width: state.compactSize.width, height: state.closedSize.height)
                    .opacity(showStickerWings ? 1 : 0)
                    .animation(.easeOut(duration: 0.2), value: showStickerWings)
                    .allowsHitTesting(false)

                CompactActivityView(
                    music: music,
                    notchWidth: state.closedSize.width,
                    height: state.closedSize.height
                )
                .frame(width: state.compactSize.width, height: state.closedSize.height)
                .opacity(showsCompact ? 1 : 0)
                .blur(radius: showsCompact ? 0 : 4)
                .animation(.easeOut(duration: 0.2), value: showsCompact)
                .allowsHitTesting(false)

                ExpandedIslandView(state: state, music: music, calendar: calendar, notepad: notepad)
                    .frame(
                        width: state.expandedSize.width,
                        height: state.expandedSize.height - state.closedSize.height
                    )
                    .padding(.top, state.closedSize.height)
                    .opacity(state.isExpanded ? 1 : 0)
                    .blur(radius: state.isExpanded ? 0 : 6)
                    .scaleEffect(state.isExpanded ? 1 : 0.9, anchor: .top)
                    .animation(
                        state.isExpanded
                        ? .easeOut(duration: 0.25).delay(0.1)
                        : .easeOut(duration: 0.2),
                        value: state.isExpanded
                    )
                    .allowsHitTesting(state.isExpanded)
            }
            .frame(width: state.currentSize.width, height: state.currentSize.height, alignment: .top)
            .background(Color.black)
            .clipShape(RoundedRectangle(cornerRadius: state.cornerRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: state.cornerRadius, style: .continuous))
            .gesture(
                TapGesture().onEnded {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.75)){
                    state.isExpanded = true
                }
            },
                including: state.isExpanded ? .subviews :.all
            )
            .scaleEffect(isPeeking ? 1.06: 1, anchor: .top)
            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: state.isHovering)
            .animation(.spring(response: 0.45, dampingFraction: 0.8), value: state.showsActivity)
            .animation(.spring(response: 0.45, dampingFraction: 0.8), value: state.showsStickers)
            .onChange(of: state.isExpanded) { _, isExpanded in
                guard isExpanded else { return }
                if state.page == .calendar {
                    Task { await calendar.load() }
                } else {
                    calendar.reload()
                }
                if music.title == nil {
                    music.refresh()
                } else {
                    music.syncPosition()
                }
            }
            .onChange(of: state.page) { _, page in
                if page == .calendar {
                    Task { await calendar.load() }
                }
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
