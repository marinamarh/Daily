//
//  Activity+Ext.swift
//  Daily
//
//  Created by Marina Marhitych on 22.12.2026.
//

import Foundation

extension Activity {
    static let defaults: [Activity] = [
        Activity(id: UUID(uuidString: "A1F4C2E8-3B7D-4C1A-9E52-6D8B0F3A7C11")!, title: "Staircase Climbing", benefit: "Builds leg strength.", goal: 10, unit: .floors, color: .purple, illustration: .staircaseClimbing),
        Activity(id: UUID(uuidString: "B7D2E915-8C4F-4A36-B1D0-2F9A6E5C4B22")!, title: "Swimming", benefit: "Full-body, joint-friendly.", goal: 10, unit: .laps, color: .cyan, illustration: .swimming),
        Activity(id: UUID(uuidString: "C3A8F6B1-5E29-4D7C-8A14-9B0C2D7E1F33")!, title: "Dancing", benefit: "Lifts your mood.", goal: 15, unit: .minutes, color: .pink, illustration: .dancing)
    ]
}
