//
//  ProgressGaugeStyle.swift
//  Daily
//
//  Created by Marina Marhitych on 23.12.2026.
//

import SwiftUI

struct ProgressGaugeStyle: GaugeStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: 4) {
            bar(configuration.value)
            marker(configuration.value)
            labels(configuration)
        }
    }
    
    private func bar(_ fraction: Double) -> some View {
        Capsule()
            .fill(.fill.tertiary)
            .overlay(alignment: .leading) {
                GeometryReader { proxy in
                    Capsule()
                        .fill(.linearGradient(
                            colors: [.orange, .cyan],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                        .frame(width: proxy.size.width * fraction)
                }
            }
            .frame(height: 12)
    }
    
    private func marker(_ fraction: Double) -> some View {
        GeometryReader { proxy in
            Image(systemName: "triangle")
                .symbolVariant(.fill)
                .font(.caption2)
                .position(
                    x: proxy.size.width * fraction,
                    y: proxy.size.height / 2
                )
        }
        .frame(height: 12)
    }
    
    private func labels(_ configuration: Configuration) -> some View {
        HStack {
            configuration.minimumValueLabel
            Spacer()
            configuration.maximumValueLabel
        }
        .font(.caption)
        .foregroundStyle(.secondary)
    }
}
