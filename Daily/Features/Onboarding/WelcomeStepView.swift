//
//  WelcomeStepView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct WelcomeStepView: View {
    
    let onContinue: () -> Void
    
    var body: some View {
        Button("Continue", action: onContinue)
    }
}

#Preview {
    WelcomeStepView {}
}
