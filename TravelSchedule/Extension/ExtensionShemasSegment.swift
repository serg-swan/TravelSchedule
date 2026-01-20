//
//  ExtensionShemasSegment.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 19.01.2026.
//

import Foundation
extension Components.Schemas.Segment {
        func toCarrierInfo() -> CarrierInfo? {

            guard
                let departureStr = departure,
                let arrivalStr = arrival,
                let duration
            else {
                return nil
            }

            let departureDate = DateFormatters.isoDateTime.date(from: departureStr)
            let arrivalDate   = DateFormatters.isoDateTime.date(from: arrivalStr)

            
            let departureTime = departureDate.map {
                DateFormatters.time.string(from: $0)
            } ?? ""

            let arrivalTime = arrivalDate.map {
                DateFormatters.time.string(from: $0)
            } ?? ""

            let startDateText = start_date
                .flatMap { DateFormatters.isoDate.date(from: $0) }
                .map { DateFormatters.russianDate.string(from: $0) } ?? "-"

            let carrier = thread?.carrier

            let carrierCard = CarrierCard(
                name: carrier?.title ?? "Неизвестный перевозчик",
                logo: carrier?.logo ?? "",
                email: carrier?.email ?? "-",
                phone: carrier?.phone ?? "-"
            )

            return CarrierInfo(
                hasTransfers: has_transfers ?? false,
                startDate: startDateText,
                departure: departureTime,
                arrival: arrivalTime,
                duration: hoursString(from: duration),
                timeOfDay: departureDate.map { timeOfDay(from: $0) } ?? .night,
                carrierCard: carrierCard
            )
        }
    }
private func timeOfDay(from date: Date) -> TimeOfDay {
    let hour = Calendar.current.component(.hour, from: date)
    
    switch hour {
    case 6..<12: return .morning
    case 12..<18: return .afternoon
    case 18..<24: return .evening
    default: return .night
    }
}
private func hoursString(from seconds: Int) -> String {
    let hours = seconds / 3600
    let remainder = hours % 10
    let tens = hours % 100
    
    let suffix: String
    if tens >= 11 && tens <= 14 {
        suffix = "часов"
    } else if remainder == 1 {
        suffix = "час"
    } else if remainder >= 2 && remainder <= 4 {
        suffix = "часа"
    } else {
        suffix = "часов"
    }
    
    return "\(hours) \(suffix)"
}
