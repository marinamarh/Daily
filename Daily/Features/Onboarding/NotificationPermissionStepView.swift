//
//  NotificationPermissionStepView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct NotificationPermissionStepView: View {
    
    let onContinue: () -> Void
    
    var body: some View {
        Button("Continue", action: onContinue)
    }
}

#Preview {
    NotificationPermissionStepView {}
}
