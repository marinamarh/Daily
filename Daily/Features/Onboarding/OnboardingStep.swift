//
//  OnboardingStep.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import Foundation

nonisolated enum OnboardingStep: Int {

    case welcome
    case notificationPermission

    var next: OnboardingStep? {
        OnboardingStep(rawValue: rawValue + 1)
    }
}
