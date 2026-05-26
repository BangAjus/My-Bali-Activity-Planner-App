//
//  Activity.swift
//  My Bali Academy App
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 09/03/26.
//

import Foundation

struct Activity: Identifiable, Codable {
    var id = UUID()
    let name: String
    let durations: [Int] // stored in minutes
}

struct PlannedItem: Identifiable {
    let id = UUID()
    let activity: Activity
    let minutes: Int
}
