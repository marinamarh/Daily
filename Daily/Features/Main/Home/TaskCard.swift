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
                Spacer()
                goalBadge
            }
            .padding(8)
            
            footer
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 32)
                .fill(.background.opacity(0.9))
        )
        .padding()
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
    }
    
    private var footer: some View {
        Group {
            if isDone {
                Text(activity.completionMessage)
                    .font(.headline)
                    .foregroundStyle(.green)
            } else {
                PrimaryButton(title: "Tap when you're done", action: onComplete)
            }
        }
        .frame(minHeight: 50)
    }
    
    private var illustration: some View {
        Image(activity.illustration.rawValue)
            .resizable()
            .scaledToFill()
            .accessibilityHidden(true)
    }
}

#Preview {
    TaskCard(activity: Activity.defaults[0], isDone: false) {}
        .dailyBackground()
}
