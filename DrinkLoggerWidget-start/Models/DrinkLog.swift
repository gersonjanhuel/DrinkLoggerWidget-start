//
//  DrinkLog.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 21/10/25.
//
import SwiftData
import Foundation

@Model
class DrinkLog {
    var id: UUID = UUID()
    var time: Date = Date()
    var amount: Int
    var drinkCategory: DrinkCategory?
    
    init(time: Date = Date(), quantity: Int, drinkCategory: DrinkCategory?) {
        self.id = UUID()
        self.time = time
        self.amount = quantity
        self.drinkCategory = drinkCategory
    }
}

