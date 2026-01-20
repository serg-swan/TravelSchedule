//
//  CarrierInfo.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 24.11.2025.
//

import Foundation

struct CarrierInfo: Identifiable, Sendable{
    let id = UUID()
    let hasTransfers: Bool
    let startDate: String
    let departure: String
    let arrival: String
    let duration: String
    let timeOfDay : TimeOfDay
    let carrierCard: CarrierCard

}
