//
//  Activity.swift
//  My Bali App 2
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 12/03/26.
//

import Foundation

struct Activity: Identifiable, Codable {
    var id = UUID()
    let name: String
    let durations: [Int] // e.g., [30, 60, 90]
}

struct PlannedItem: Identifiable {
    let id = UUID()
    let activity: Activity
    let minutes: Int
}
