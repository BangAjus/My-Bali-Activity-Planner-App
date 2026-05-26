//
//  ContentView.swift
//  My Bali Academy App
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 09/03/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var store = PlannerStore()
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Settings") {
                    Stepper("Time: \(store.targetHours, specifier: "%.1f") hrs", value: $store.targetHours, in: 0.5...12, step: 0.5)
                    
                    Button("Generate Plan") {
                        store.findAllPlans()
                    }
                    .buttonStyle(.borderedProminent)
                }
                
                Section("Found \(store.allFoundPlans.count) Plans") {
                    
                    if store.allFoundPlans.isEmpty {
                        Text("No plans generated yet.")
                            .foregroundColor(.secondary)
                    }
                    else {
                        ForEach(0..<store.allFoundPlans.count, id: \.self) { index in
                            NavigationLink("Plan #\(index + 1)") {
                                PlanDetailView(plan: store.allFoundPlans[index])
                            }
                        }
                    }
                }
                            
                // Navigation to Library
                Section {
                    NavigationLink(destination: ActivityLibraryView(store: store)) {
                        Text("Manage Activity Library")
                    }
                }
            }
            .navigationTitle("Activity Planner")
        }
    }
}

// The Small Detail Screen
struct PlanDetailView: View {
    
    let plan: [PlannedItem]
    
    var body: some View {
        List(plan) { item in
            HStack {
                Text(item.activity.name)
                Spacer()
                Text("\(item.minutes)m").bold()
            }
        }.navigationTitle("Plan Details")
    }
}

#Preview {
    ContentView()
}

