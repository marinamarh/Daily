//
//  ProgressSection.swift
//  Daily
//
//  Created by Marina Marhitych on 23.12.2026.
//

import SwiftUI

struct ProgressSection: View {
    
    let summary: ProgressSummary
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Progress")
                .font(.title)
                .fontWeight(.bold)
            
            ProgressCard(summary: summary)
        }
    }
}

#Preview {
    ProgressSection(
        summary: ProgressSummary(
            title: "Daily goal",
            value: 2,
            goal: 5,
            unit: "tasks",
            updatedAt: .now
        )
    )
    .padding()
}
