//
//  ProgressBar.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 29.11.2025.
//

import SwiftUI

extension CGFloat {
    static let progressBarCornerRadius: CGFloat = 6
    static let progressBarHeight: CGFloat = 6
}

struct ProgressBar: View {
    var numberOfSections: Int
    var currentImage: Int
    let progress: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(width: geometry.size.width, height: .progressBarHeight)
                    .foregroundColor(.white)
                
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(
                        width: geometry.size.width * filledProgress(),
                        height: .progressBarHeight
                    )
                    .foregroundColor(.blueUniversal)
            }
            .mask {
                MaskView(numberOfSections: numberOfSections) // твоя маска остаётся
            }
        }
    }
    
    
    private func filledProgress() -> CGFloat {
        guard numberOfSections > 0 else { return 0 }
        let completedSections = CGFloat(currentImage)
        let totalSections = CGFloat(numberOfSections)
        return min((completedSections + progress) / totalSections, 1)
    }
}

private struct MaskView: View {
    let numberOfSections: Int
    
    var body: some View {
        HStack {
            ForEach(0..<numberOfSections, id: \.self) { _ in
                MaskFragmentView()
            }
        }
    }
}

private struct MaskFragmentView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: .progressBarCornerRadius)
            .fixedSize(horizontal: false, vertical: true)
            .frame(height: .progressBarHeight)
            .foregroundStyle(.white)
    }
}

#Preview {
    Color.orange
        .ignoresSafeArea()
        .overlay(
            ProgressBar(numberOfSections: 2, currentImage: 1, progress: 0.5)
                .padding()
        )
}
