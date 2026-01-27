//
//  CarriersRowView.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 12.11.2025.
//

import SwiftUI


import SwiftUI

struct CarriersRowView: View {
    // MARK: - Properties
    let carrier: CarrierInfo
    var onSelect: (() -> Void)? = nil
    
    // MARK: - Body
    var body: some View {
        NavigationLink{
            CarrierCardView(card: carrier.carrierCard)
        }label:{
            VStack(spacing: 18) {
                headerSection
                timeSection
            }
            .padding(14)
            .background(Color(.lightGray))
            .cornerRadius(24)
            .colorScheme(.light)
        }
    }
    
    // MARK: - Vievs
    private var headerSection: some View {
        HStack {
            logoView
            
            VStack(alignment: .leading) {
                titleRow
                
                if  carrier.hasTransfers {
                    Text("С пересадкой")
                        .font(.system(size: 12))
                        .foregroundColor(Color(.redUniversal))
                }
            }
        }
    }
    
    private var logoView: some View {
        AsyncImage(url: URL(string: carrier.carrierCard.logo)) { phase in
            switch phase {
            case .empty:
                ProgressView()

            case .success(let image):
                image
                    .resizable()
            case .failure:
                Image(systemName: "photo")
                    .resizable()
                       .scaledToFit()
                       .foregroundColor(.gray)
                       .padding(2)
            @unknown default:
                EmptyView()
            }
        }
        .frame(width: 38, height: 38)
        .cornerRadius(12)

    }
    
    private var titleRow: some View {
        HStack {
            Text(carrier.carrierCard.name)
                .font(.system(size: 17))
            Spacer()
            Text(carrier.startDate)
                .font(.system(size: 12))
        }
    }
    
    private var timeSection: some View {
        HStack {
            Text(carrier.departure)
                .font(.system(size: 17))
            
            dividerLine
            
            Text(carrier.duration)
                .font(.system(size: 12))
            
            dividerLine
            
            Text(carrier.arrival)
                .font(.system(size: 17))
        }
    }
    
    private var dividerLine: some View {
        Rectangle()
            .fill(Color.grayUniversal)
            .frame(height: 1)
    }
}

#Preview {
    CarriersRowView(
        carrier: CarrierInfoMock.carriers.first!
    )
}
