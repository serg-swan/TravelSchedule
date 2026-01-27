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
        
        let cities: [City] =
        (response.countries ?? [])
            .flatMap { country in
                (country.regions ?? []).flatMap { region in
                    (region.settlements ?? []).compactMap { settlement in
                        
                        guard let cityName = settlement.title ?? region.title , !cityName.isEmpty else { return nil }
                        
                        let stations: [CityStation] = (settlement.stations ?? []).compactMap { station in
                            guard
                                let name = station.title ?? station.popular_title ?? station.short_title, !name.isEmpty,
                                let code = station.code ?? station.codes?.yandex_code, !code.isEmpty
                            else { return nil }
                            
                            return CityStation(name: name, code: code)
                        }
                        guard !stations.isEmpty else { return nil }
                        return City(name: cityName, stations: stations)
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
