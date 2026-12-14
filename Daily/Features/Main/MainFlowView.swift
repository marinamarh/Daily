//
//  MainFlowView.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI

struct MainFlowView: View {
    
    @State private var selection: MainTab = .home
    
    var body: some View {
        TabView(selection: $selection) {
            ForEach(MainTab.allCases) { tab in
                Tab(value: tab) {
                    destination(for: tab)
                } label: {
                    Label {
                        Text(tab.title)
                    } icon: {
                        tab.image
                    }
                }
            }
        }
        .tabBarMinimizeBehavior(.onScrollUp)
    }
    
    @ViewBuilder
    private func destination(for tab: MainTab) -> some View {
        switch tab {
        case .home:
            HomeView()
        case .analytics:
            AnalyticsView()
        case .calendar:
            CalendarView()
        case .profile:
            ProfileView()
        }
    }
}

#Preview {
    MainFlowView()
}
