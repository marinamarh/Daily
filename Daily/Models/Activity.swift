//
//  Activity.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct Activity: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var benefit: String
    var goal: Int
    var unit: ActivityUnit
    var completionMessage: String
    var color: ActivityColor
    var illustration: ActivityIllustration

    var goalResource: LocalizedStringResource {
        "\(goal) \(unit.title)"
    }
    
    var backgroundColor: Color {
        color.color
    }

    var image: Image {
        illustration.image
    }
}
