//
//  LogDrinkIntent.swift
//  DrinkLogger-starter
//
//  Created by Gerson Janhuel on 27/10/25.
//
import Foundation
import AppIntents

struct LogDrinkIntent: AppIntent {
    @Dependency var loggerDataManager: LoggerDataManager
    
    static var title: LocalizedStringResource = "Log a drink"
    static var description: IntentDescription = IntentDescription("Log your drink type and amount in Drink Logger")
    
    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        
        // ambil input dari user
        // save ke swift data
        let drinkCategory = try loggerDataManager.fetchDrinkCategory(id: drinkCategory.id)
        
        loggerDataManager.logNewDrink(quantity: amount, drinkCategory: drinkCategory)
        
        return .result(dialog: "\(amount)ml of \(drinkCategory.name) has been logged.")
    }
    
    @Parameter(title: "Drink Category")
    var drinkCategory: DrinkCategoryEntity
    
    @Parameter(title: "Amount (ml)")
    var amount: Int
    
}



//struct LogDrinkIntent: AppIntent {
//    @Dependency var navigationManager: NavigationManager
//    
//    static var title: LocalizedStringResource = "Log a drink"
//    static var description: IntentDescription = IntentDescription("Log your drink type and amount in Drink Logger")
//    
//    static var supportedModes: IntentModes = .foreground
//    
//    @MainActor
//    func perform() async throws -> some IntentResult {
//        // logic deeplink
//        navigationManager.openAddForm = true
//        
//        return .result()
//    }
//}
