//
//  AppLaunchModel.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 17.01.2026.
//

import Foundation
@MainActor
@Observable
final class AppLaunchModel{
    enum State {
        case loading
        case ready(NetworkClient)
        case failed(ErrorStateType)
    }
    var state: State = .loading
    init() {
        Task {
            await load()
        }
    }
    
    private func load() async {
        do {
            let client = try await NetworkClient.makeShared()
            self.state = .ready(client)
        } catch {
            let errorType = NetworkErrorMapper.map(error)
            
            self.state = .failed(errorType)
        }
    }
}
