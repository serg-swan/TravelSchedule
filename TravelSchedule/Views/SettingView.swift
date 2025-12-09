//
//  SettingView.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 24.11.2025.
//

import SwiftUI

struct SettingView: View {
    @State private var showAgreement = false
    @Bindable var theme: ThemeManager
    var body: some View {
       
            ZStack{
                Color.whiteDay.ignoresSafeArea(.all)
                VStack{
                    
                    HStack {
                        Text("Тёмная тема")
                            .font(.body)
                        Spacer()
                        
                        Toggle("", isOn: $theme.isDark)
                        
                            .labelsHidden()
                            .tint(.green)
                    }
                    
                    .padding(.vertical, 19)
                    
                    Button{
                        showAgreement = true
                    } label: {
                        HStack {
                            Text("Пользовательское соглашение")
                                .font(.body)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.blackDay)
                        }
                    }
                    Spacer()
                    Text("Приложение использует API «Яндекс.Расписания»")
                        .padding(.bottom, 16)
                        .font(.system(size: 12, weight: .regular))
                    Text("Версия 1.0 (beta)")
                        .font(.system(size: 12, weight: .regular))
                        .padding(.bottom, 8)
                    
                }
                .padding()
                .fullScreenCover(isPresented: $showAgreement) {
                    UserAgreementView()
                }
            }
        }
    }


#Preview {
    SettingView(
        theme:  ThemeManager()
    )
}
