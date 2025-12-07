//
//  StoryView.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 29.11.2025.
//

import SwiftUI

struct StoryView: View {
    var story: Story
    var imageIndex: Int
    
    var body: some View {
        Image(story.backgroundImage[imageIndex])
            .resizable()
            .cornerRadius(40)
            .overlay(
                VStack {
                    Spacer()
                    VStack(alignment: .leading, spacing: 10) {
                        Text(story.title)
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.whiteUniversal)
                            .lineLimit(2)
                        Text(story.description)
                            .font(.system(size: 20))
                            .lineLimit(3)
                            .foregroundColor(.whiteUniversal)
                            .lineLimit(3)
                    }
                    .padding(.init(top: 0, leading: 16, bottom: 40, trailing: 16))
                }
            )
        
    }
}

#Preview {
    StoryView(story: .story1, imageIndex: 0)
}
