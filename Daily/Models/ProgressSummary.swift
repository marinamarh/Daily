//
//  ProgressSummary.swift
//  Daily
//
//  Created by Marina Marhitych on 23.12.2026.
//

import Foundation

nonisolated struct ProgressSummary {
    let title: LocalizedStringResource
    let value: Int
    let goal: Int
    let unit: LocalizedStringResource
    let updatedAt: Date?
}
