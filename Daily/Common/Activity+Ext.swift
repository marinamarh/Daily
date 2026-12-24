//
//  Activity+Ext.swift
//  Daily
//
//  Created by Marina Marhitych on 22.12.2026.
//

import Foundation

extension Activity {
    static let defaults: [Activity] = [
        Activity(title: "Staircase Climbing", benefit: "Builds leg strength.", goal: 10, unit: .floors, color: .purple, illustration: .staircaseClimbing),
        Activity(title: "Swimming", benefit: "Full-body, joint-friendly.", goal: 10, unit: .laps, color: .cyan, illustration: .swimming),
        Activity(title: "Dancing", benefit: "Lifts your mood.", goal: 15, unit: .minutes, color: .pink, illustration: .dancing)
    ]
}
