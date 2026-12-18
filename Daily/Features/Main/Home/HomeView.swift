//
//  HomeView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var selectedDate: Date = .now
    
    var body: some View {
        NavigationStack {
            VStack {
                header
                DayStripView(selection: $selectedDate)
                ScrollView {}
            }
            .padding(.horizontal)
            .dailyBackground()
        }
    }
    
    private var header: some View {
        HStack {
            Text(selectedDate.formatted(.dateTime.month(.wide)))
                .font(.title2)
                .bold()
            Spacer()
            if !selectedDate.isToday {
                todayButton
                    .transition(.opacity)
            }
        }
        .foregroundStyle(.white)
        .frame(minHeight: 44)
    }
    
    private var todayButton: some View {
        Button("today") {
            withAnimation(.snappy) {
                selectedDate = .now
            }
        }
        .buttonStyle(.plain)
        .font(.headline)
        .frame(minWidth: 44, minHeight: 44)
        .contentShape(.rect)
    }
}

#Preview {
    HomeView()
}
