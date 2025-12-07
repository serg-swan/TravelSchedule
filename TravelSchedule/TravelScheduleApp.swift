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
    var body: some Scene {
        WindowGroup {
            TabBarView(
                tm : themeManager
            )
                .environment(themeManager)
                .preferredColorScheme(themeManager.isDark ? .dark : .light)
        }
    }
}
