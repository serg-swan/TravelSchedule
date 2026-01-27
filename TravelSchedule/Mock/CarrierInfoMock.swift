//
//  CarrierMockData.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 24.11.2025.
//

import Foundation

struct CarrierInfoMock {
    static let carriers: [CarrierInfo] = [
        CarrierInfo(hasTransfers: true, startDate: "14 января", departure: "22:30", arrival: "08:15", duration: "20 часов", timeOfDay: .evening, carrierCard: CarrierCardMock.card[0]),
        CarrierInfo(hasTransfers: false, startDate: "15 января", departure: "01:15", arrival: "09:00", duration: "9 часов", timeOfDay: .night, carrierCard: CarrierCardMock.card[0]),
        CarrierInfo(hasTransfers: false, startDate: "16 января", departure: "12:30", arrival: "21:00", duration: "9 часов", timeOfDay: .afternoon, carrierCard: CarrierCardMock.card[0]),
        CarrierInfo(hasTransfers: true, startDate: "14 января", departure: "22:30", arrival: "08:15", duration: "20 часов", timeOfDay: .evening, carrierCard: CarrierCardMock.card[0]),
        CarrierInfo(hasTransfers: true, startDate: "14 января", departure: "22:30", arrival: "08:15", duration: "20 часов", timeOfDay: .evening, carrierCard: CarrierCardMock.card[0]),
        CarrierInfo(hasTransfers: true, startDate: "14 января", departure: "22:30", arrival: "08:15", duration: "20 часов", timeOfDay: .evening, carrierCard: CarrierCardMock.card[0])
]
        
}

