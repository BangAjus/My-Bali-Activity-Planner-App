//
//  PlannerStore.swift
//  My Bali App 2
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 12/03/26.
//

import Foundation
import Combine
import SwiftUI

class PlannerStore: ObservableObject {
    @Published var targetHours: Double = 4.0
    @Published var selectedPlan: [PlannedItem]? = nil
    
    // Hardcoded Library for simplicity
    let availableActivities: [Activity] = [
        Activity(name: "Exercise", durations: [30, 60]),
        Activity(name: "Gaming", durations: [60, 120]),
        Activity(name: "Coding", durations: [60, 90, 120]),
        Activity(name: "Reading", durations: [30, 60]),
        Activity(name: "Nap", durations: [30])
    ]
    
    func generateOnePlan() {
        let targetMinutes = Int(targetHours * 60)
        var currentPath: [PlannedItem] = []
        
        // Reset before starting
        self.selectedPlan = nil
        
        if findPath(remaining: targetMinutes, index: 0, path: &currentPath) {
            self.selectedPlan = currentPath
        }
    }
    
    private func findPath(remaining: Int, index: Int, path: inout [PlannedItem]) -> Bool {
        // Base Case: We hit the goal exactly
        if remaining == 0 { return true }
        
        // Safety Check: Out of activities or overshot time
        if remaining < 0 || index >= availableActivities.count {
            return false
        }
        
        let activity = availableActivities[index]
        
        // Try durations for this activity
        for duration in activity.durations.shuffled() {
            if duration <= remaining {
                path.append(PlannedItem(activity: activity, minutes: duration))
                if findPath(remaining: remaining - duration, index: index + 1, path: &path) {
                    return true
                }
                path.removeLast() // Backtrack
            }
        }
        
        // Try skipping this activity entirely
        return findPath(remaining: remaining, index: index + 1, path: &path)
    }
}
