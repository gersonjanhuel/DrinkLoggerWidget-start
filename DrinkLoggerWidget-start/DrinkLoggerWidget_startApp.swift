//
//  DrinkLoggerWidget_startApp.swift
//  DrinkLoggerWidget-start
//
//  Created by Gerson Janhuel on 30/10/25.
//

import SwiftUI
import SwiftData
import AppIntents

@main
struct DrinkLoggerWidget_startApp: App {
    @State private var loggerDataManager = LoggerDataManager()
    @State private var navigationManager = NavigationManager()
    
    init() {
        let navigationManager = navigationManager
        AppDependencyManager.shared.add(dependency: navigationManager)
        
        let loggerDataManager = loggerDataManager
        AppDependencyManager.shared.add(dependency: loggerDataManager)
        
    }
    
    var body: some Scene {
        
        WindowGroup {
            TodaysView()
        }
        .environment(loggerDataManager)
        .environment(navigationManager)
        .modelContainer(loggerDataManager.modelContainer)
        
    }
}
