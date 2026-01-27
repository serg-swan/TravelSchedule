//
//  AllStationsService.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 29.10.2025.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

typealias AllStations = Components.Schemas.AllStationsResponse

protocol AllStationsServiceProtocol: Sendable {
    func getAllStations() async throws -> AllStations
}

final class AllStationsService: AllStationsServiceProtocol , Sendable{
    private let client: Client
    private let apikey: String = APIKey.apiKey
    
    init(client: Client) {
        self.client = client
    }
    
    func getAllStations() async throws -> AllStations {
       let response = try await client.getAllStations(query: .init(apikey: apikey))

        let responseBody = try response.ok.body.html

       let limit = 50 * 1024 * 1024 // 50Mb
       let fullData = try await Data(collecting: responseBody, upTo: limit)

       let allStations = try JSONDecoder().decode(AllStations.self, from: fullData)

       return allStations
    }
}
