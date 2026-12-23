//
//  DayStripView.swift
//  Daily
//
//  Created by Marina Marhitych on 15.12.2026.
//

import SwiftUI

struct DayStripView: View {
    
    @Binding var selection: Date
    
    private let visibleOffsets = -2...2
    private let step: CGFloat = 16
    
    private var selectedDay: Date {
        Calendar.current.startOfDay(for: selection)
    }
    
    private var days: [Date] {
        visibleOffsets.map { selectedDay.adding(days: $0) }
    }
    
    var body: some View {
        HStack(alignment: .top) {
            ForEach(days, id: \.self) { day in
                dayItem(day)
            }
        }
        .sensoryFeedback(.selection, trigger: selectedDay)
    }
    
    @ViewBuilder
    private func dayItem(_ day: Date) -> some View {
        let distance = abs(selectedDay.days(to: day))
        
        Button {
            withAnimation(.snappy) {
                selection = day
            }
        } label: {
            dayLabel(day, isSelected: distance == 0)
        }
        .buttonStyle(.plain)
        .padding(.top, CGFloat(2 - distance) * step)
        .opacity(distance == 2 ? 0.5 : 1)
        .transition(.opacity)
        .accessibilityAddTraits(distance == 0 ? .isSelected : [])
    }
    
    private func dayLabel(_ day: Date, isSelected: Bool) -> some View {
        VStack {
            Image(systemName: "arrowtriangle.down")
                .symbolVariant(.fill)
                .font(.caption2)
                .opacity(isSelected ? 1 : 0)
            Text(day.formatted(.dateTime.weekday(.abbreviated)))
            Text(day.formatted(.dateTime.day()))
        }
        .font(.headline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    @Previewable @State var date = Date.now
    
    DayStripView(selection: $date)
        .dailyBackground()
}
