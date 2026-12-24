//
//  DayState.swift
//  Daily
//
//  Created by Marina Marhitych on 23.12.2026.
//

import Foundation

enum DayState: Equatable {
    case past
    case today
    case future
    
    init(date: Date) {
        if date.isPast {
            self = .past
        } else if date.isFuture {
            self = .future
        } else {
            self = .today
        }
    }
}
