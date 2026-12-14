//
//  ActivityIllustration.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

nonisolated enum ActivityIllustration: String, CaseIterable, Identifiable, Codable, Hashable {
    case cycling
    case staircaseClimbing
    case swimming
    case gardening
    case dancing
    case cleaning
    case stretching
    case running
    case drinkWater
    case screenBreak
    case hobbies
    case readBook

    var id: Self { self }

    var image: Image {
        Image(decorative: rawValue)
    }
}
