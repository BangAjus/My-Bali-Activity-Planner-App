//
//  ViewModel.swift
//  My Bali Academy App
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 09/03/26.
//

import Foundation
import Combine
import SwiftUI

class PlannerStore: ObservableObject {
    @Published var availableActivities: [Activity] = [
        Activity(name: "Exercise", durations: [30, 60, 90]),
        Activity(name: "Gaming", durations: [30, 60, 90, 120]),
        Activity(name: "Cooking", durations: [30, 60])
    ]
    
    @Published var targetHours: Double = 4.0
    @Published var allFoundPlans: [[PlannedItem]] = []
    
    func findAllPlans() {
        let targetMinutes = Int(targetHours * 60)
        var currentPath: [PlannedItem] = []
        self.allFoundPlans = []
        
        search(remaining: targetMinutes, index: 0, path: &currentPath)
        self.allFoundPlans.shuffle() // Randomize for variety
    }
    
    private func search(remaining: Int, index: Int, path: inout [PlannedItem]) {
        if remaining == 0 {
            allFoundPlans.append(path)
            return
        }
        if remaining < 0 || index >= availableActivities.count { return }
        
        let currentActivity = availableActivities[index]
        
        for duration in currentActivity.durations {
            path.append(PlannedItem(activity: currentActivity, minutes: duration))
            search(remaining: remaining - duration, index: index + 1, path: &path)
            path.removeLast()
        }
        
        search(remaining: remaining, index: index + 1, path: &path)
    }
}
