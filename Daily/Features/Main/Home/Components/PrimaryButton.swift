//
//  PrimaryButton.swift
//  Daily
//
//  Created by Marina Marhitych on 18.12.2026.
//

import SwiftUI

struct PrimaryButton: View {
    
    let title: LocalizedStringResource
    let action: () -> Void
    
    var body: some View {
        Button(title, action: action)
            .buttonSizing(.flexible)
            .font(.headline)
            .foregroundStyle(.primary)
            .buttonStyle(.bordered)
            .controlSize(.large)
    }
}

#Preview {
    PrimaryButton(title: "Tap when you done") {}
        .padding()
}
