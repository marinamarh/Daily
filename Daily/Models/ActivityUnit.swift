//
//  ActivityUnit.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import Foundation

nonisolated enum ActivityUnit: String, CaseIterable, Identifiable, Codable, Hashable {
    case kilometers
    case floors
    case laps
    case glasses
    case minutes

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .kilometers:
            "km"
        case .floors:
            "floors"
        case .laps:
            "laps"
        case .glasses:
            "glasses"
        case .minutes:
            "min"
        }
    }
}
