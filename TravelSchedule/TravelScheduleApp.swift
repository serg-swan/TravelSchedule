//
//  TravelScheduleApp.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 21.10.2025.
//

import SwiftUI

@main
struct TravelScheduleApp: App {
    @State private var themeManager = ThemeManager()
    @State private var launchModel = AppLaunchModel()
   
    var body: some Scene {
        WindowGroup {
            switch launchModel.state {
            case .loading:
                ProgressView("Загрузка...")
                
            case .failed(let error):
                ErrorStateView(type: error)
                
            case .ready(let networkClient):
                let vm = StartViewModel(networkClient: networkClient)
                TabBarView(
                    vm: vm,
                    tm: themeManager
                )
                .environment(themeManager)
                .preferredColorScheme(themeManager.isDark ? .dark : .light)
            }
                
        }
    }
}


