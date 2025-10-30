//
//  DrinkCategoryEntity.swift
//  DrinkLogger-starter
//
//  Created by Gerson Janhuel on 27/10/25.
//

import Foundation
import AppIntents

struct DrinkCategoryEntity: AppEntity {
    let id: UUID
    let name: String
    
    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Drink Category"
    
    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(stringLiteral: name)
    }
    
    static var defaultQuery = DrinkCategoryEntityQuery()
    
    
}

struct DrinkCategoryEntityQuery: EntityQuery {
    @Dependency var loggerDataManager: LoggerDataManager
    
    func entities(for identifiers: [UUID]) async throws -> [DrinkCategoryEntity] {
        
        let drinkCategories = try await loggerDataManager.fetchDrinkCategories(matching: #Predicate<DrinkCategory> { identifiers.contains($0.id) })
        
        return drinkCategories.map(\.entity)
        
    }
    
    func suggestedEntities() async throws ->  [DrinkCategoryEntity] {
        
        let drinkCategories = try await loggerDataManager.fetchDrinkCategories()
        return drinkCategories.map(\.entity)
    }
}
