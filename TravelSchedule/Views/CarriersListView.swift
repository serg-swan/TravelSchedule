//
//  CarriersListView.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 12.11.2025.
//

import SwiftUI

struct CarriersListView: View {
    // MARK: - Properties
    @Environment(\.dismiss) private var dismiss
    @State private var vm: CarriersViewModel
  
    init(vm: CarriersViewModel) {
           _vm = State(initialValue: vm)
          }
   
    // MARK: - Body
    var body: some View {
        ZStack {
            VStack {
                titleView
                if let error = vm.networkErrorType {
                    ErrorStateView(type: error)
                }else{
                    carriersList
                }
            }
            
            bottomFilterButton
                .padding()
        }
        .task {
          await vm.loadCarriers()
        }
        .background(Color(.whiteDay))
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
    }
    
    
    // MARK: - Title View
    private var titleView: some View {
        Text(vm.titleText)
            .padding(.horizontal, 16)
            .font(.system(size: 24, weight: .bold))
    }
    
    
    // MARK: - Carriers List
    private var carriersList: some View {
        ScrollView(showsIndicators: false) {
            if vm.filteredCarriers().isEmpty {
                emptyPlaceholder
            } else {
                LazyVStack(spacing: 8) {
                    ForEach(vm.filteredCarriers()) { carrier in
                        Button{
                            
                        }label:{
                            CarriersRowView(carrier: carrier)
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .padding(.bottom, 19)
    }
    
    
    // MARK: - Empty Placeholder
    private var emptyPlaceholder: some View {
        VStack {
            Spacer()
            Text("Вариантов нет")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.blackDay)
                .padding(.vertical, 176)
            Spacer()
        }
    }
    
    
    // MARK: - Bottom Filter Button
    private var bottomFilterButton: some View {
        VStack {
            Spacer()
            NavigationLink {
                FilterView(selectedTimes: $vm.selectedTimes,
                           showTransfers: $vm.showTransfers)
            } label: {
                HStack(spacing: 4) {
                    Text("Уточнить время")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)
                    
                    if !vm.selectedTimes.isEmpty || vm.showTransfers != nil {
                        Image(systemName: "circle.fill")
                            .resizable()
                            .foregroundColor(.red)
                            .frame(width: 8, height: 8)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(20)
                .background(.blueUniversal)
                .cornerRadius(16)
            }
            .padding(.bottom, 8)
        }
    }
}



