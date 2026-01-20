//
//  StartViewModel.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 10.11.2025.
//

import Foundation
import SwiftUI
@MainActor
@Observable

final class StartViewModel {
    // MARK: - Initializers
    var networkClient: NetworkClient
    var networkErrorType: ErrorStateType?
    init(networkClient: NetworkClient, networkErrorType: ErrorStateType? = nil) {
        self.networkClient = networkClient
        self.networkErrorType = networkErrorType
    }
    
    // MARK: - Public Properties
    var from : CitySelection = CitySelection(selectedCity: "",
                                             selectedStation: "",
                                             searchText: "",
                                             code: "")
    var to : CitySelection = CitySelection(selectedCity: "",
                                           selectedStation: "",
                                           searchText: "",
                                           code: "")
    var filteredFromCities: [City] {
        filterCities(searchText: from.searchText)
    }
    var filteredToCities: [City] {
        filterCities(searchText: to.searchText)
    }
    var filteredFromStations: [CityStation] {
        filterStations(cityName: from.selectedCity, searchText: from.searchText)
    }
    var filteredToStations: [CityStation] {
        filterStations(cityName: to.selectedCity, searchText: to.searchText)
    }
    // MARK: - Private Properties
    private(set) var allCities: [City] = []
    
    // MARK: - Public Methods
    func loadInitialData() async  {
        do {
            allCities = try await networkClient.getAllStations()
        } catch {
            networkErrorType = NetworkErrorMapper.map(error)
        }
    }
    // MARK: - Private Methods
    private func filterCities(searchText: String) -> [City] {
        let allCities = allCities
        if searchText.isEmpty { return allCities }
        let query = searchText.lowercased()
        return allCities.filter { $0.name.lowercased().contains(query) }
    }
    
    private func filterStations(cityName: String, searchText: String) -> [CityStation] {
        guard let city = allCities.first(where: { $0.name == cityName }) else { return [] }
        if searchText.isEmpty { return city.stations }
        let query = searchText.lowercased()
        return city.stations.filter { $0.name.lowercased().contains(query) }
    }
    
}

