//
//  NetworkClient.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 08.01.2026.
//

import Foundation
import OpenAPIURLSession

actor NetworkClient {
    
    private let client: Client
    private init(client: Client) {
        self.client = client
    }
    
    static func makeShared() async throws -> NetworkClient {
        let url = try await Servers.Server1.url()
        let client = await Client(serverURL: url, transport: URLSessionTransport())
        return NetworkClient(client: client)
    }
    
    func getAllStations() async throws -> [City] {
        let service: AllStationsServiceProtocol = await AllStationsService(client: client)
        let response = try await service.getAllStations()
        
        var cities: [City] = []
        
        for country in response.countries ?? [] {
            for region in country.regions ?? [] {
                for settlement in region.settlements ?? [] {
                    
                    let cityName =
                    settlement.title ?? region.title
                    
                    guard let cityName, !cityName.isEmpty else { continue }
                    
                    let stations = (settlement.stations ?? []).compactMap { station -> CityStation? in
                        let name =
                        station.title ??
                        station.popular_title ??
                        station.short_title
                        
                        let code =
                        station.code ??
                        station.codes?.yandex_code
                        
                        guard
                            let name, !name.isEmpty,
                            let code, !code.isEmpty
                        else { return nil }
                        
                        return CityStation(name: name, code: code)
                    }
                    
                    if !stations.isEmpty {
                        cities.append(
                            City(name: cityName, stations: stations)
                        )
                    }
                }
            }
        }
        
        return cities
    }
    
    func getSchedualBetweenStations(from: String, to: String) async throws -> SchedualBetweenStations{
        let servise: SchedualBetweenStationsServiceProtocol = await SchedualBetweenStationsService(client: client)
        let response = try await servise.getSchedualBetweenStations(from: from,
                                                                    to: to)
        return response
    }
    
}
