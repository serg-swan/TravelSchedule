//
//  Station.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 24.11.2025.
//

import Foundation

struct CityStation: Identifiable , Sendable{
    let id = UUID()
    let name: String
    let code: String
}
