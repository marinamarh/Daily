//
//  TaskDeck.swift
//  Daily
//
//  Created by Marina Marhitych on 22.12.2026.
//

//
//  TaskDeck.swift
//  Daily
//
//  Created by Marina Marhitych on 22.12.2026.
//

import SwiftUI

struct TaskDeck: View {
    
    let activities: [Activity]
    let completedIDs: Set<Activity.ID>
    let onComplete: (Activity) -> Void
    
    private let peek: CGFloat = 14
    
    var dayState: DayState = .today
    
    var body: some View {
        ZStack {
            ForEach(Array(activities.prefix(3).enumerated()), id: \.element.id) { depth, activity in
                card(activity, at: depth)
            }
        }
        .padding(.top, peek * 2)
    }
    
    private func card(_ activity: Activity, at depth: Int) -> some View {
        TaskCard(
            activity: activity,
            isDone: completedIDs.contains(activity.id),
            onComplete: { onComplete(activity) },
            dayState: dayState
        )
        .scaleEffect(1 - CGFloat(depth) * 0.05, anchor: .top)
        .offset(y: -CGFloat(depth) * peek)
        .opacity(1 - Double(depth) * 0.25)
        .zIndex(-Double(depth))
        .allowsHitTesting(depth == 0)
        .accessibilityHidden(depth > 0)
        .transition(.opacity)
    }
}

#Preview {
    TaskDeck(activities: Activity.defaults, completedIDs: []) { _ in }
        .padding()
        .dailyBackground()
}
