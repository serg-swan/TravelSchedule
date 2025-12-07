//
//  CarrierCard.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 04.12.2025.
//

import Foundation
struct CarrierCard: Identifiable {
    let id: UUID = UUID()
    let name: String
    let image: String
    let email: String
    let phone: String
}
