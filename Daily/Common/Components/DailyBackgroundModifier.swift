//
//  DailyBackgroundModifier.swift
//  Daily
//
//  Created by Marina Marhitych on 18.12.2026.
//

import SwiftUI

struct DailyBackgroundModifier: ViewModifier {
    
    let color: ActivityColor
    
    func body(content: Content) -> some View {
        content
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background {
                gradient
            }
    }
    
    private var gradient: some View {
        color.color
            .overlay {
                LinearGradient(
                    colors: [.clear, Color(.systemBackground)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.4), value: color)
    }
}

extension View {
    func dailyBackground(_ color: ActivityColor = .purple) -> some View {
        modifier(DailyBackgroundModifier(color: color))
    }
}

#Preview {
    Color.clear
        .dailyBackground()
}
