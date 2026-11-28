//
//  StickerStore.swift
//  Isle_Project
//
//  Created by Gian Lardizabal on 11/19/26.
//

import AppKit
import Observation

enum StickerSide {
    case left, right

    var fileName: String {
        switch self {
        case .left: "left"
        case .right: "right"
        }
    }
}

enum StickerError: Error {
    case notAnImage, fileTooLarge, tooManyPixels
}

@Observable
final class StickerStore {
    static let maxFileBytes = 5_000_000
    static let maxPixels = 1024

    var isEnabled = UserDefaults.standard.bool(forKey: SettingsKeys.stickersEnabled) {
        didSet { UserDefaults.standard.set(isEnabled, forKey: SettingsKeys.stickersEnabled) }
    }
    var scale = UserDefaults.standard.object(forKey: SettingsKeys.stickerScale) as? Double ?? 1.0 {
        didSet { UserDefaults.standard.set(scale, forKey: SettingsKeys.stickerScale) }
    }

    private(set) var left: NSImage?
    private(set) var right: NSImage?

    private let folder: URL = {
        let folder = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("isle/stickers", isDirectory: true)
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return folder
    }()

    init() {
        left = NSImage(contentsOf: url(for: .left))
        right = NSImage(contentsOf: url(for: .right))
    }

    var hasStickers: Bool {
        left != nil || right != nil
    }

    func image(for side: StickerSide) -> NSImage? {
        side == .left ? left : right
    }

    func setSticker(from source: URL, for side: StickerSide) throws {
        let data = try Data(contentsOf: source)
        guard data.count <= Self.maxFileBytes else { throw StickerError.fileTooLarge }
        guard let image = NSImage(data: data), let rep = image.representations.first
        else { throw StickerError.notAnImage }
        guard rep.pixelsWide <= Self.maxPixels, rep.pixelsHigh <= Self.maxPixels
        else { throw StickerError.tooManyPixels }

        try data.write(to: url(for: side), options: .atomic)
        if side == .left { left = image } else { right = image }
    }

    func remove(_ side: StickerSide) {
        try? FileManager.default.removeItem(at: url(for: side))
        if side == .left { left = nil } else { right = nil }
    }

    private func url(for side: StickerSide) -> URL {
        folder.appendingPathComponent(side.fileName)
    }
}
