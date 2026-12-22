//
//  Activity+Ext.swift
//  Daily
//
//  Created by Marina Marhitych on 22.12.2026.
//

import Foundation

extension Activity {
    static let defaults: [Activity] = [
        Activity(title: "Staircase Climbing", benefit: "Builds leg strength.", goal: 10, unit: .floors, completionMessage: "Done! Look how high you got.", color: .purple, illustration: .staircaseClimbing),
        Activity(title: "Swimming", benefit: "Full-body, joint-friendly.", goal: 10, unit: .laps, completionMessage: "Done! Even further next time?", color: .cyan, illustration: .swimming),
        Activity(title: "Dancing", benefit: "Lifts your mood.", goal: 15, unit: .minutes, completionMessage: "Done! Keep going.", color: .pink, illustration: .dancing)
    ]
}
