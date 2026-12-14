//
//  MainTab.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

enum MainTab: CaseIterable, Identifiable {
    
    case home
    case analytics
    case calendar
    case profile
    
    var id: Self { self }
    
    var title: LocalizedStringResource {
        switch self {
        case .home:
            "Home"
        case .analytics:
            "Analytics"
        case .calendar:
            "Calendar"
        case .profile:
            "Profile"
        }
    }
    
    var image: Image {
        switch self {
        case .home:
            Image(systemName: "house")
        case .analytics:
            Image(systemName: "chart.bar")
        case .calendar:
            Image(systemName: "calendar")
        case .profile:
            Image(systemName: "person.crop.circle")
        }
    }
}
