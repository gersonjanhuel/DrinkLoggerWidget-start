//
//  DrinkLoggerShortcuts.swift
//  DrinkLogger-starter
//
//  Created by Gerson Janhuel on 27/10/25.
//
import AppIntents
import Foundation

struct DrinkLoggerShortcuts: AppShortcutsProvider {
    
    static var appShortcuts: [AppShortcut] {
        
        AppShortcut(
            intent: LogDrinkIntent(),
            phrases: [
                "Log my drink with \(.applicationName)"
            ],
            shortTitle: "Log my drink",
            systemImageName: "mug"
        )
        
        AppShortcut(
            intent: TodaysDrinkSummaryIntent(),
            phrases: [
                "Get my drink summary for today in \(.applicationName)"
            ],
            shortTitle: "Todays drink summary",
            systemImageName: "sparkles"
        )
        
    }
}
