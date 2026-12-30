//
//  TaskRecord.swift
//  Daily
//
//  Created by Marina Marhitych on 30.12.2026.
//

import Foundation
import SwiftData

@Model
final class TaskRecord {
    var date: Date
    var activity: Activity
    var order: Int = 0
    var progress: Int
    var completedAt: Date?
    var updatedAt: Date
    
    var isCompleted: Bool {
        completedAt != nil
    }
    
    init(
        date: Date,
        activity: Activity,
        order: Int,
        progress: Int = 0,
        completedAt: Date? = nil,
        updatedAt: Date = .now
    ) {
        self.date = date.startOfDay
        self.activity = activity
        self.order = order
        self.progress = progress
        self.completedAt = completedAt
        self.updatedAt = updatedAt
    }
}
