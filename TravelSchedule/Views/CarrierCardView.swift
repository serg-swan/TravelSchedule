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
            AsyncImage(url: URL(string: card.logo)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                               .resizable()
                               .scaledToFit()
                case .failure:
                    Image(systemName: "photo")
                           .resizable()
                           .scaledToFit()
                           .foregroundColor(.gray)
                           .padding(20)
                @unknown default:
                    EmptyView()
                }
            }
            .frame(height: 104)
            .frame(maxWidth: .infinity, alignment: .center)
            .background(Color(.whiteUniversal))
            .cornerRadius(24)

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
                if !card.phone.isEmpty {
                       let cleanPhone = card.phone.filter { "+0123456789".contains($0) }
                       Link(card.phone, destination: URL(string: "tel://\(cleanPhone)")!)
                        .font(.system(size: 12))
                        .foregroundColor(Color(.blueUniversal))
                }else {
                    Text(card.phone)
                                      .font(.system(size: 12))
                                    .foregroundColor(Color(.blueUniversal))
                }
            }
            Spacer()
                .padding(.top, 12)
                .padding(.bottom, 12)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
