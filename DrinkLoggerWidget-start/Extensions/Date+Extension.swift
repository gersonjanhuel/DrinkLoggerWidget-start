//
//  Date+Extension.swift
//  DrinkLogger
//
//  Created by Gerson Janhuel on 21/10/25.
//

import Foundation

extension Date {
    static func time(hour: Int, minute: Int, of date: Date = .now) -> Date {
        return Calendar.current.date(bySettingHour: hour, minute: minute, second: 0, of: date) ?? .now
    }
    
    func plainString() -> String {
        let formatter = DateFormatter()
        //formatter.dateFormat = "dd/MM/yyyy"
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
}
