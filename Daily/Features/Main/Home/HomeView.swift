//
//  HomeView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var selectedDate: Date = .now
    @State private var completions: [Date: [Activity.ID: Date]] = [:]
    
    private let activities = Activity.defaults
    
    private var selectedDay: Date {
        Calendar.current.startOfDay(for: selectedDate)
    }
    
    private var completedIDs: Set<Activity.ID> {
        Set(completions[selectedDay, default: [:]].keys)
    }
    
    private var doneCount: Int {
        activities.count { completedIDs.contains($0.id) }
    }
    
    private var queue: [Activity] {
        let pending = activities.filter { !completedIDs.contains($0.id) }
        return pending.isEmpty ? Array(activities.suffix(1)) : pending
    }
    
    private var frontColor: ActivityColor {
        queue.first?.color ?? .purple
    }
    
    private var daySummary: ProgressSummary {
        ProgressSummary(
            title: "Daily goal",
            value: doneCount,
            goal: activities.count,
            unit: "tasks",
            updatedAt: completions[selectedDay]?.values.max()
        )
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                header
                DayStripView(selection: $selectedDate)
                content
            }
            .padding(.horizontal)
            .dailyBackground(frontColor)
        }
    }
    
    private var header: some View {
        HStack {
            Text(selectedDate.formatted(.dateTime.month(.wide)))
                .font(.title2)
                .bold()
            Spacer()
            if !selectedDate.isToday {
                todayButton
                    .transition(.opacity)
            }
        }
        .foregroundStyle(.white)
        .frame(minHeight: 44)
    }
    
    private var todayButton: some View {
        Button("Today") {
            withAnimation(.snappy) {
                selectedDate = .now
            }
        }
        .buttonStyle(.plain)
        .font(.headline)
        .frame(minWidth: 44, minHeight: 44)
        .contentShape(.rect)
    }
    
    private var content: some View {
        ScrollView {
            VStack {
                TaskDeck(
                    activities: queue,
                    completedIDs: completedIDs,
                    onComplete: complete
                )
                progressLine
                ProgressSection(summary: daySummary)
            }
        }
        .scrollIndicators(.hidden)
        .sensoryFeedback(.success, trigger: completions)
    }
    
    private var progressLine: some View {
        Text("\(doneCount) done today, \(activities.count - doneCount) yet to complete")
            .font(.subheadline)
            .foregroundStyle(.secondary)
    }
    
    private func complete(_ activity: Activity) {
        withAnimation(.snappy) {
            completions[selectedDay, default: [:]][activity.id] = .now
        }
    }
}

#Preview {
    HomeView()
}
