//
//  DailyBackgroundModifier.swift
//  Daily
//
//  Created by Marina Marhitych on 18.12.2026.
//

import SwiftUI

struct DailyBackgroundModifier: ViewModifier {
    private var colors: [Color] {
        [
            Color(
                red: 201 / 255,
                green: 174 / 255,
                blue: 252 / 255
            ),
            Color(.white)
        ]
    }
    
    func body(content: Content) -> some View {
        content
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background(
                LinearGradient(
                    colors: colors,
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }
}

extension View {
    func dailyBackground() -> some View {
        modifier(DailyBackgroundModifier())
    }
}

#Preview {
    Color.clear
        .dailyBackground()
}
