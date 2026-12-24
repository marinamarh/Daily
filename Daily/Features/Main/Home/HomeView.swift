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
        selectedDate.startOfDay
    }
    
    private var dayState: DayState {
        DayState(date: selectedDay)
    }
    
    private var completedIDs: Set<Activity.ID> {
        Set(completions[selectedDay, default: [:]].keys)
    }
    
    private var doneCount: Int {
        activities.count { completedIDs.contains($0.id) }
    }
    
    private var todayActivities: [Activity] {
        let pending = activities.filter { !completedIDs.contains($0.id) }
        return pending.isEmpty ? Array(activities.suffix(1)) : pending
    }
    
    private var pastActivities: [Activity] {
        let completed = activities.filter { completedIDs.contains($0.id) }
        return completed.isEmpty ? activities : completed
    }
    
    private var deckActivities: [Activity] {
        switch dayState {
        case .past:
            pastActivities
        case .today:
            todayActivities
        case .future:
            activities
        }
    }
    
    private var frontColor: ActivityColor {
        deckActivities.first?.color ?? .purple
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
        Button {
            withAnimation(.snappy) {
                selectedDate = .now
            }
        } label: {
            Text("Today")
                .font(.headline)
        }
        .buttonStyle(.plain)
    }
    
    private var content: some View {
        ScrollView {
            VStack {
                TaskDeck(
                    activities: deckActivities,
                    completedIDs: completedIDs,
                    onComplete: complete,
                    dayState: dayState
                )
                progressLine
                ProgressSection(summary: daySummary)
            }
        }
        .scrollIndicators(.hidden)
        .sensoryFeedback(.success, trigger: completions)
    }
    
    private var progressLine: some View {
        Group {
            switch dayState {
            case .past:
                Text("\(doneCount) of \(activities.count) completed")
            case .today:
                Text("\(doneCount) done today, \(activities.count - doneCount) yet to complete")
            case .future:
                Text("\(activities.count) tasks planned")
            }
        }
        .font(.subheadline)
        .foregroundStyle(.secondary)
    }
    
    private func complete(_ activity: Activity) {
        guard dayState == .today else { return }
        withAnimation(.snappy) {
            completions[selectedDay, default: [:]][activity.id] = .now
        }
    }
}

#Preview {
    HomeView()
}
