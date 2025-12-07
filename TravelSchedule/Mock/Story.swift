//
//  Story.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 29.11.2025.
//

import SwiftUI

struct Story: Identifiable, Hashable {
    let id = UUID()
    let previewImage: String
    let backgroundImage: [String]
    let title: String
    let description: String

    static let story1 = Story(
        previewImage: "stories1",
        backgroundImage: ["image11", "image12"],
        title: "Text Text Text Text Text Text Text Text Text Text",
        description: "Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text"
    )
 
    static let story2 = Story(
        previewImage: "stories2",
        backgroundImage: ["image21", "image22"],
        title: "Text Text Text Text Text Text Text Text Text Text",
        description: "Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text"
    )
    
    static let story3 = Story(
        previewImage: "stories3",
        backgroundImage: ["image31", "image32"],
        title: "Text Text Text Text Text Text Text Text Text Text",
        description: "Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text"
    )
    static let story4 = Story(
        previewImage: "stories4",
        backgroundImage: ["image41", "image42"],
        title: "Text Text Text Text Text Text Text Text Text Text",
        description: "Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text Text"
    )
}
