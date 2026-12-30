//
//  DailyApp.swift
//  Daily
//
//  Created by Marina Marhitych on 14.12.2026.
//

import SwiftUI
import SwiftData

@main
struct DailyApp: App {
    private let container: ModelContainer
    @State private var taskStore: TaskStore
    
    init() {
        do {
            let container = try ModelContainer(for: TaskRecord.self)
            self.container = container
            _taskStore = State(initialValue: TaskStore(modelContext: container.mainContext))
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            RootFlowView()
                .environment(taskStore)
        }
        .modelContainer(container)
    }
}
