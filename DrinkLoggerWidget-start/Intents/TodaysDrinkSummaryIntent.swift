//
//  TodaysDrinkSummaryIntent.swift
//  DrinkLogger-starter
//
//  Created by Gerson Janhuel on 27/10/25.
//

import AppIntents
import SwiftUI


struct TodaysDrinkSummaryIntent: AppIntent {
    @Dependency var loggerDataManager: LoggerDataManager
    
    static var title: LocalizedStringResource = "Get Todays Drink Summary"
    static var description: IntentDescription = IntentDescription("Get the total amount of drinks you've logged for today.")
    
    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog & ReturnsValue<String> & ShowsSnippetView {
        
        let (summaryDict, summaryString) = try loggerDataManager.getTodayDrinkSummary()
        
        let dialog = IntentDialog("Here's your drink summary: \(summaryString)")
        
        let snippetView = TodaysDrinkSummaryView(summary: summaryDict)
        
        return .result(value: summaryString, dialog: dialog, view: snippetView)
    }
}
