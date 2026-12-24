//
//  ProgressCard.swift
//  Daily
//
//  Created by Marina Marhitych on 23.12.2026.
//

import SwiftUI

struct ProgressCard: View {
    
    let summary: ProgressSummary
    
    private var isDone: Bool {
        summary.value >= summary.goal
    }
    
    private var subtitle: LocalizedStringResource {
        isDone ? "Goal reached" : "\(summary.goal - summary.value) \(summary.unit) to your goal"
    }
    
    private var updatedText: String? {
        guard let updatedAt = summary.updatedAt else { return nil }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.doesRelativeDateFormatting = true
        return formatter.string(from: updatedAt)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            header
            gauge
            footer
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.thickMaterial)
        )
    }
    
    private var header: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(summary.title)
                    .font(.title3.bold())
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(summary.value, format: .number)
                    .font(.largeTitle.bold())
                Text(summary.unit)
                    .foregroundStyle(.secondary)
            }
        }
    }
    
    private var gauge: some View {
        Gauge(
            value: Double(min(summary.value, summary.goal)),
            in: 0...Double(summary.goal)
        ) {
            Text(summary.title)
        } currentValueLabel: {
            Text("\(summary.value) \(summary.unit)")
        } minimumValueLabel: {
            Text("0")
        } maximumValueLabel: {
            Text("\(summary.goal) \(summary.unit)")
        }
        .gaugeStyle(ProgressGaugeStyle())
    }
    
    private var footer: some View {
        HStack {
            if let updatedText {
                Text("Last updated \(updatedText)")
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "circle")
                .symbolVariant(.fill)
                .imageScale(.small)
                .foregroundStyle(isDone ? Color.green : Color.orange)
            Text(isDone ? "Done" : "In progress")
        }
        .font(.caption)
    }
}

#Preview {
    ProgressCard(
        summary: ProgressSummary(
            title: "Daily goal",
            value: 2,
            goal: 5,
            unit: "tasks",
            updatedAt: .now
        )
    )
    .padding()
}
