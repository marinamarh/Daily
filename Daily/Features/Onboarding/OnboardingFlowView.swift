//
//  OnboardingFlowView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct OnboardingFlowView: View {
    
    let onCompleted: () -> Void
    
    @State private var path = [OnboardingStep]()
    
    var body: some View {
        NavigationStack(path: $path) {
            destination(for: .welcome)
                .navigationDestination(for: OnboardingStep.self) { step in
                    destination(for: step)
                }
        }
    }
    
    @ViewBuilder
    private func destination(for step: OnboardingStep) -> some View {
        switch step {
        case .welcome:
            WelcomeStepView {
                advance(from: step)
            }
        case .notificationPermission:
            NotificationPermissionStepView {
                advance(from: step)
            }
        }
    }
    
    private func advance(from step: OnboardingStep) {
        if let next = step.next {
            path.append(next)
        } else {
            onCompleted()
        }
    }
}

#Preview {
    OnboardingFlowView {}
}
