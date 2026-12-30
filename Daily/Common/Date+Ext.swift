//
//  Date+Ext.swift
//  Daily
//
//  Created by Marina Marhitych on 15.12.2026.
//

import Foundation

nonisolated extension Date {
    
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
    
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
    
    var isTheSameHour: Bool {
        Calendar.current.compare(self, to: .now, toGranularity: .hour) == .orderedSame
    }
    
    var isPast: Bool {
        Calendar.current.compare(self, to: .now, toGranularity: .day) == .orderedAscending
    }
    
    var isFuture: Bool {
        Calendar.current.compare(self, to: .now, toGranularity: .day) == .orderedDescending
    }
    
    func adding(days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: self) ?? self
    }
    
    func days(to date: Date) -> Int {
        Calendar.current.dateComponents([.day], from: self, to: date).day ?? 0
    }
}
