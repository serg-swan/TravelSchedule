//
//  CarrierCardView.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 04.12.2025.
//

import SwiftUI

struct CarrierCardView: View {
    @Environment(\.dismiss) private var dismiss
    var card: CarrierCard
    
    var body: some View {
        VStack(alignment: .leading){
            Image(card.image)
                .resizable()
                .scaledToFit()
                .padding(.bottom, 16)
            Text(card.name)
                .font(.system(size: 24, weight: .bold))
                .padding(.bottom, 16)
            VStack(alignment: .leading){
                Text("E-mail")
                    .font(.system(size: 17))
                Text(card.email)
                    .font(.system(size: 12))
                    .foregroundColor(Color(.blueUniversal))
            }
            .padding(.top, 12)
            .padding(.bottom, 12)
            VStack(alignment: .leading){
                Text("Телефон")
                    .font(.system(size: 17))
                Text(card.phone)
                    .font(.system(size: 12))
                    .foregroundColor(Color(.blueUniversal))
            }
            Spacer()
                .padding(.top, 12)
                .padding(.bottom, 12)
            
        }
        
        
        .padding()
        .background(Color(.whiteDay))
        
        .navigationTitle("Информация о перевозчике")
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
        
    }
    
}

#Preview {
    CarrierCardView(card: CarrierCardMock.card[0])
}
