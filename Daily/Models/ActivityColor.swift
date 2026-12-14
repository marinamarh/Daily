//
//  ActivityColor.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

nonisolated enum ActivityColor: String, CaseIterable, Identifiable, Codable, Hashable {
    case blue
    case purple
    case cyan
    case teal
    case pink
    case indigo

    var id: Self { self }

    var color: Color {
        switch self {
        case .blue: .blue
        case .purple: .purple
        case .cyan: .cyan
        case .teal: .teal
        case .pink: .pink
        case .indigo: .indigo
        }
    }
}
