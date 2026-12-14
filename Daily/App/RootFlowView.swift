//
//  RootFlowView().swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct RootFlowView: View {
    
    @AppStorage("hasCompletedOnboarding")
    private var hasCompletedOnboarding = false
    
    var body: some View {
        ZStack {
            Group {
                if hasCompletedOnboarding {
                    MainFlowView()
                } else {
                    OnboardingFlowView {
                        hasCompletedOnboarding = true
                    }
                }
            }
            .transition(.opacity)
        }
        .animation(.default, value: hasCompletedOnboarding)
    }
}

#Preview {
    RootFlowView()
}
