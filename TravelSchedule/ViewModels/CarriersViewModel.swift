//
//  CarriersViewModel.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 16.01.2026.
//

import Foundation
@MainActor
@Observable
final class CarriersViewModel {
    // MARK: - Initializers
    let networkClient: NetworkClient
    var from : CitySelection
    let to: CitySelection
    init(networkClient: NetworkClient, from: CitySelection, to: CitySelection) {
        self.networkClient = networkClient
        self.from = from
        self.to = to
        
    }
    
    // MARK: - Public Properties
    var networkErrorType: ErrorStateType?
    var selectedTimes: [TimeOfDay] = []
    var showTransfers: Bool? = nil
    var carriers: [CarrierInfo] = []
    var titleText: String {
        let from = "\(from.selectedCity) (\(from.selectedStation))"
        let to   = "\(to.selectedCity) (\(to.selectedStation))"
        
        return ("\(from) — \(to)")
    }
    
    // MARK: - Private Properties
    private(set) var isLoaded = false
    
    // MARK: - Private Properties
     func filteredCarriers() -> [CarrierInfo] {
        carriers.filter { carrier in
            let matchesTime = selectedTimes.isEmpty
            || selectedTimes.contains(carrier.timeOfDay)
            let hasTransfer = carrier.hasTransfers
            let matchesTransfer: Bool = {
                switch showTransfers {
                case true:  return true
                case false: return !hasTransfer
                case nil:   return true
                }
            }()
            return matchesTime && matchesTransfer
        }
    }
    
    func loadCarriers() async  {
        do {
            guard !isLoaded else { return }
            isLoaded = true
            try await fetchCarriers()
        } catch {
            isLoaded = false
            networkErrorType = NetworkErrorMapper.map(error)
        }
    }
    
    // MARK: - Private Methods
    private func fetchCarriers() async throws {
        let response = try await networkClient.getSchedualBetweenStations(from: from.code,
                                                                          to: to.code)
        let infos = response.segments?
            .compactMap { $0.toCarrierInfo() } ?? []
        self.carriers = infos
    }
    
}
