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
    case pink
    case gray
    
    var id: Self { self }
    
    var color: Color {
        switch self {
        case .blue: Color(red: 67 / 255, green: 148 / 255, blue: 211 / 255)
        case .purple: Color(red: 201 / 255, green: 174 / 255, blue: 252 / 255)
        case .cyan: Color(red: 59 / 255, green: 181 / 255, blue: 250 / 255)
        case .pink: Color(red: 253 / 255, green: 167 / 255, blue: 164 / 255)
        case .gray: Color(red: 94 / 255, green: 134 / 255, blue: 164 / 255)
        }
    }
}
