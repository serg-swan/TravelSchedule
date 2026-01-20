//
//  ExtensionDate.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 18.01.2026.
//

import Foundation
extension Date {
    static var todayISO: String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .current
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
   
}

