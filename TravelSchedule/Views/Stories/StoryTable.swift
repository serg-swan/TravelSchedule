//
//  StoryTable.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 30.11.2025.
//

import SwiftUI

struct StoryTable: View {
    var stories: [Story]
    var viewedStories: Set<UUID>

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(stories) { story in
                    ZStack(alignment: .bottom){
                        let isViewed = viewedStories.contains(story.id)
                        
                        Image(story.previewImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 92, height: 140)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay(
                                Group {
                                    if !isViewed {
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(Color.blueUniversal, lineWidth: 4)
                                            .padding(2)
                                    }
                                }
                            )
                            .opacity(isViewed ? 0.5 : 1)
                            .onTapGesture {
                                
                                openStory(story)
                            }
                        Text("\(story.title)")
                            .padding(8)
                            .lineLimit(3)
                            .frame(width: 92)
                            .font(.system(size: 12))
                            .foregroundColor(.whiteUniversal)
                    }
                }
                
            }
            .padding(.leading, 16)
        }
    }
      var openStory: (Story) -> Void
}

#Preview {
    StoryTable(stories: [Story.story1, Story.story2, Story.story3, Story.story4], viewedStories: [], openStory: {_ in})
}

