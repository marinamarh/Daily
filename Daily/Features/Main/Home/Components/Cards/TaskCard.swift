//
//  TaskCard.swift
//  Daily
//
//  Created by Marina Marhitych on 18.12.2026.
//

import SwiftUI

struct TaskCard: View {
    
    let activity: Activity
    let isDone: Bool
    let onComplete: () -> Void
    
    var dayState: DayState = .today
    
    private var isPreview: Bool {
        dayState == .future || (dayState == .past && !isDone)
    }
    
    var body: some View {
        VStack {
            Spacer()
            infoPanel
        }
        .frame(minHeight: 520)
        .background {
            illustration
        }
        .clipShape(.rect(cornerRadius: 32))
    }
    
    private var infoPanel: some View {
        VStack {
            HStack(alignment: .top) {
                VStack(alignment: .leading) {
                    Text(activity.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(activity.benefit)
                        .font(.subheadline)
                }
                .foregroundStyle(isPreview ? .secondary : .primary)
                Spacer()
                goalBadge
            }
            .padding(4)
            
            footer
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 32)
                .fill(.thickMaterial)
        )
        .padding(8)
    }
    
    private var goalBadge: some View {
        VStack {
            Text("Goal")
            Text(activity.goalResource)
        }
        .font(.subheadline)
        .fontWeight(.semibold)
        .foregroundStyle(.white)
        .padding()
        .background(
            activity.color.color,
            in: .rect(cornerRadius: 8)
        )
        .opacity(isPreview ? 0.7 : 1)
    }
    
    private var footer: some View {
        Group {
            if isDone {
                doneLabel
            } else if dayState == .today {
                PrimaryButton(title: "Tap when you're done", action: onComplete)
            } else {
                PrimaryButton(title: "Tap when you're done", action: onComplete)
                    .disabled(true)
            }
        }
        .frame(minHeight: 50)
    }
    
    private var doneLabel: some View {
        Label("Done! Keep going.", systemImage: "checkmark.circle.fill")
            .font(.headline)
            .foregroundStyle(.green)
    }
    
    private var illustration: some View {
        Image(activity.illustration.rawValue)
            .resizable()
            .scaledToFill()
            .saturation(isPreview ? 0.55 : 1)
            .accessibilityHidden(true)
    }
}

#Preview {
    TaskCard(activity: Activity.defaults[0], isDone: false) {}
        .dailyBackground()
}
