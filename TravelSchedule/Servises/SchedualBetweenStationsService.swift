//
//  SchedualBetweenStationsService.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 27.10.2025.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

typealias SchedualBetweenStations = Components.Schemas.Segments

protocol SchedualBetweenStationsServiceProtocol {
    func getSchedualBetweenStations(from: String, to: String) async throws -> SchedualBetweenStations
}

final class SchedualBetweenStationsService: SchedualBetweenStationsServiceProtocol {
    private let client: Client
    private let apikey: String = APIKey.apiKey
    
    init(client: Client) {
        self.client = client
    }
    
    func getSchedualBetweenStations(from: String, to: String) async throws -> SchedualBetweenStations{
        let response = try await client.getSchedualBetweenStations(query: .init(
            apikey: apikey,
            from: from,
            to: to,
            date: Date.todayISO,
            limit: 30,
            transfers: true
          
            
        ))
        return try  response.ok.body.json
    }
}
