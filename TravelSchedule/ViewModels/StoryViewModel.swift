//
//  StoryViewModel.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 30.11.2025.
//

import Foundation
import SwiftUI
@MainActor
@Observable
final class StoryViewModel {
    
    // MARK: - Исходные данные
    var stories: [Story] = []
    var viewedStories: Set<UUID> = []
    var isPresentStory: Bool = false
    
    // MARK: - Состояние
    var currentStoryIndex: Int = 0
    var currentImageIndex: Int = 0
    var progress: CGFloat = 0
    
    // MARK: - Текущая сторис
    var currentStory: Story {
        return stories[currentStoryIndex]
    }
    
    // MARK: - Таймер
    private var timer: Timer?
    
    init(stories: [Story]) {
        self.stories = stories
        startTimer()
    }
    
    // MARK: - Работа таймера
    func startTimer() {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { [weak self] _ in
            Task { @MainActor in
                   self?.onTick()
               }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
    }
    
    // MARK: - Логика прогресса
    private func onTick() {
        let secondsPerImage: CGFloat = 5
        let step = 0.05 / secondsPerImage
        
        progress += step
        
        if progress >= 1 {
            progress = 0
            nextImage()
        }
    }
    
    // MARK: - Переходы между картинками
    func nextImage() {
        if currentStory == stories.last && currentImageIndex == currentStory.backgroundImage.count - 1 {
            isPresentStory = false
        }
            else{
            
            if currentImageIndex + 1 < currentStory.backgroundImage.count {
                currentImageIndex += 1
            } else {                 nextStory()
            }
            progress = 0
        }
    }
    
    func previousImage() {
        if currentImageIndex > 0 {
            currentImageIndex -= 1
        } else {
            previousStory()
        }
        progress = 0
    }
    func markCurrentStoryAsViewed() {
        let story = stories[currentStoryIndex]
        viewedStories.insert(story.id)
    }
    // MARK: - Переходы между сторис
    func nextStory() {
        currentStoryIndex = (currentStoryIndex + 1) % stories.count
        currentImageIndex = 0
        progress = 0
    }
    
    func previousStory() {
        currentStoryIndex = (currentStoryIndex - 1 + stories.count) % stories.count
        currentImageIndex = 0
        progress = 0
    }
    
}
