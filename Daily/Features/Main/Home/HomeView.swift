//
//  HomeView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    @Environment(TaskStore.self) private var taskStore
    
    @State private var selectedDate: Date = .now

    private var selectedDay: Date {
        selectedDate.startOfDay
    }
    
    private var dayState: DayState {
        DayState(date: selectedDay)
    }
    
    private var activities: [Activity] {
        taskStore.records(for: selectedDay).map(\.activity)
    }
    
    private var completedIDs: Set<Activity.ID> {
        taskStore.completedIDs(for: selectedDay)
    }
    
    private var doneCount: Int {
            completedIDs.count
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
        taskStore.summary(for: selectedDay)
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
        .sensoryFeedback(.success, trigger: doneCount)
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
        withAnimation(.snappy) {
            taskStore.complete(activity, on: selectedDay)
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: TaskRecord.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    HomeView()
        .environment(TaskStore(modelContext: container.mainContext))
        .modelContainer(container)
}
