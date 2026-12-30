//
//  TaskStore.swift
//  Daily
//
//  Created by Marina Marhitych on 30.12.2026.
//

import Foundation
import SwiftData

@Observable
final class TaskStore {
    private let modelContext: ModelContext
    private(set) var recordsByDay: [Date: [TaskRecord]] = [:]

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        loadAll()
        prepareToday()
    }

    func prepareToday() {
        let today = Date.now.startOfDay
        guard recordsByDay[today] == nil else {
            return
        }

        let created = makeRecords(for: today)
        for record in created {
            modelContext.insert(record)
        }
        recordsByDay[today] = created
        save()
    }
    
    func records(for date: Date) -> [TaskRecord] {
        let day = date.startOfDay
        if let existing = recordsByDay[day] {
            return existing
        }
        if day.isToday {
            prepareToday()
            return recordsByDay[day] ?? []
        }
        return makeRecords(for: day)
    }

    func completedIDs(for date: Date) -> Set<Activity.ID> {
        Set(records(for: date).filter(\.isCompleted).map(\.activity.id))
    }

    func summary(for date: Date) -> ProgressSummary {
        let dayRecords = records(for: date)

        return ProgressSummary(
            title: "Daily goal",
            value: dayRecords.count(where: \.isCompleted),
            goal: dayRecords.count,
            unit: "tasks",
            updatedAt: dayRecords.compactMap(\.completedAt).max()
        )
    }

    func complete(_ activity: Activity, on date: Date) {
        guard let record = todayRecord(for: activity, on: date) else { return }
        setProgress(record.activity.goal, for: record)
    }

    func updateProgress(_ progress: Int, for activity: Activity, on date: Date) {
        guard let record = todayRecord(for: activity, on: date) else { return }
        setProgress(progress, for: record)
    }

    private func loadAll() {
        let descriptor = FetchDescriptor<TaskRecord>(
            sortBy: [SortDescriptor(\.date), SortDescriptor(\.order)]
        )
        do {
            let fetched = try modelContext.fetch(descriptor)
            recordsByDay = Dictionary(grouping: fetched, by: \.date)
        } catch {
            assertionFailure("Fetch failed: \(error)")
        }
    }

    private func makeRecords(for day: Date) -> [TaskRecord] {
        Activity.defaults.enumerated().map { order, activity in
            TaskRecord(date: day, activity: activity, order: order)
        }
    }

    private func save() {
        do {
            try modelContext.save()
        } catch {
            assertionFailure("Save failed: \(error)")
        }
    }

    private func todayRecord(for activity: Activity, on date: Date) -> TaskRecord? {
        guard date.isToday else {
            return nil
        }
        return records(for: date).first { $0.activity.id == activity.id }
    }

    private func setProgress(_ progress: Int, for record: TaskRecord) {
        let now = Date.now
        record.progress = min(max(0, progress), record.activity.goal)
        record.completedAt = record.progress >= record.activity.goal ? (record.completedAt ?? now) : nil
        record.updatedAt = now
        save()
    }
}
