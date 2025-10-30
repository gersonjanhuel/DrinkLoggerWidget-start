//
//  DrinkCategory.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 21/10/25.
//
import SwiftData
import Foundation

@Model
class DrinkCategory {
    var id: UUID = UUID()
    @Attribute(.unique) var name: String = ""
    @Relationship(deleteRule: .nullify, inverse: \DrinkLog.drinkCategory) var drinks: [DrinkLog] = []
    
    init(name: String) {
        self.id = UUID()
        self.name = name
    }
    
    var entity: DrinkCategoryEntity {
        DrinkCategoryEntity(id: id, name: name)
    }
}
