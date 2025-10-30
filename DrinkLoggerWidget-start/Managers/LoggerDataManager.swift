//
//  LoggerDataManager.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 22/10/25.
//
import SwiftUI
import SwiftData
import WidgetKit

@Observable @MainActor
class LoggerDataManager {
    
    var modelContainer: ModelContainer
    
    init() {
        modelContainer = try! ModelContainer(for: DrinkLog.self, DrinkCategory.self)
        
        // insert dummy data if firstTime
        let isFirstTime = !UserDefaults.standard.bool(forKey: "hasLaunchedBefore")
        if isFirstTime {
            insertDummyData()
            UserDefaults.standard.set(true, forKey: "hasLaunchedBefore")
        }
    }
    
    private func insertDummyData() {
        // insert dummy data
        let drinkCategory1 = DrinkCategory(name: "Water")
        let drinkCategory2 = DrinkCategory(name: "Coffee")
        let drinkCategory3 = DrinkCategory(name: "Tea")
        let drinkCategory4 = DrinkCategory(name: "Milk")
        let drinkCategory5 = DrinkCategory(name: "Juice")
        
        let drinkLog1 = DrinkLog(time: Date.time(hour: 8, minute: 15), quantity: 120, drinkCategory: drinkCategory1)
        let drinkLog2 = DrinkLog(time: Date.time(hour: 9, minute: 30), quantity: 200, drinkCategory: drinkCategory1)
        let drinkLog3 = DrinkLog(time: Date.time(hour: 10, minute: 05), quantity: 50, drinkCategory: drinkCategory2)
        
        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
        let drinkLog4 = DrinkLog(time: Date.time(hour: 7, minute: 30, of: yesterday), quantity: 90, drinkCategory: drinkCategory1)
        let drinkLog5 = DrinkLog(time: Date.time(hour: 11, minute: 05, of: yesterday), quantity: 250, drinkCategory: drinkCategory2)
        
        
        modelContainer.mainContext.insert(drinkLog1)
        modelContainer.mainContext.insert(drinkLog2)
        modelContainer.mainContext.insert(drinkLog3)
        modelContainer.mainContext.insert(drinkLog4)
        modelContainer.mainContext.insert(drinkLog5)
        
        // manual insert these 
        modelContainer.mainContext.insert(drinkCategory3)
        modelContainer.mainContext.insert(drinkCategory4)
        modelContainer.mainContext.insert(drinkCategory5)
        
    }
        
    func logNewDrink(time: Date = .now, quantity: Int, drinkCategory: DrinkCategory) {
        let newDrinkLog = DrinkLog(time: time, quantity: quantity, drinkCategory: drinkCategory)
        modelContainer.mainContext.insert(newDrinkLog)
        try? modelContainer.mainContext.save()
        WidgetCenter.shared.reloadTimelines(ofKind: "MyStaticWidget")
        WidgetCenter.shared.reloadTimelines(ofKind: "MyInteractiveWidget")
        WidgetCenter.shared.reloadTimelines(ofKind: "MyConfigurableWidget")
    }
    
    func fetchDrinkCategory(id: UUID) throws -> DrinkCategory {
        let descriptor = FetchDescriptor<DrinkCategory>(predicate: #Predicate { $0.id == id } )
        return try modelContainer.mainContext.fetch(descriptor).first!
    }
    
    func fetchDrinkCategory(name: String) throws -> DrinkCategory {
        let descriptor = FetchDescriptor<DrinkCategory>(predicate: #Predicate { $0.name == name } )
        return try modelContainer.mainContext.fetch(descriptor).first!
    }
    
    func fetchDrinkCategories(
        matching predicate: Predicate<DrinkCategory> = #Predicate { _ in true },
        sortBy: [SortDescriptor<DrinkCategory>] = [SortDescriptor(\.name, order: .forward)],
        limit: Int? = nil
    ) throws -> [DrinkCategory] {
        var drinkCategoriesDescriptor = FetchDescriptor<DrinkCategory>(predicate: predicate, sortBy: sortBy)
        drinkCategoriesDescriptor.fetchLimit = limit
        return try modelContainer.mainContext.fetch(drinkCategoriesDescriptor)
    }
    
    func fetchDrinkLogs(for date: Date = .now) throws -> [DrinkLog] {
        let startOfDay = Calendar.current.startOfDay(for: date)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!
        
        let predicate = #Predicate<DrinkLog> {
            $0.time >= startOfDay && $0.time < endOfDay
        }
        
        let descriptor = FetchDescriptor<DrinkLog>(predicate: predicate, sortBy: [SortDescriptor(\.time, order: .forward)])
        let drinkLogs = try modelContainer.mainContext.fetch(descriptor)
        return drinkLogs
    }
    
    func deleteLog(_ drinkLog: DrinkLog) {
        modelContainer.mainContext.delete(drinkLog)
        try? modelContainer.mainContext.save()
        WidgetCenter.shared.reloadTimelines(ofKind: "MyStaticWidget")
        WidgetCenter.shared.reloadTimelines(ofKind: "MyInteractiveWidget")
        WidgetCenter.shared.reloadTimelines(ofKind: "MyConfigurableWidget")
        
    }
    
    func getTodayDrinkSummary(for date: Date = .now) throws -> ([String: Int], String) {
        let drinkLogs = try fetchDrinkLogs(for: date)
        
        // dictionary
        var summary: [String: Int] = [:]
        for log in drinkLogs {
            summary[log.drinkCategory!.name, default: 0] += log.amount
        }
        
        // return the string form of the dictionary
        var summaryString = "\(date.formatted(date: .abbreviated, time: .omitted))\n"
        summaryString = summaryString + summary.map { "\($0.key): \($0.value)ml" }.joined(separator: ", ")
        return (summary, summaryString)
    }
    
    func getLatestDrinkLog() throws -> DrinkLog? {
        let descriptor = FetchDescriptor<DrinkLog>(sortBy: [SortDescriptor(\.time, order: .forward)])
        
        return try modelContainer.mainContext.fetch(descriptor).last
    }
}
