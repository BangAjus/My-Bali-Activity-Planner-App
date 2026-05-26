//
//  ContentView.swift
//  My Bali App 2
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 12/03/26.
//

import SwiftUI

// --- GENERATOR VIEW ---
struct ContentView: View {
    @StateObject var store = PlannerStore()
    @State private var showingResult = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 10) {
                    Image(systemName: "clock.badge.checkmark")
                        .font(.system(size: 80))
                        .foregroundColor(.green)
                    Text("Activity Solver")
                        .font(.largeTitle.bold())
                }
                .padding(.top, 40)
                
                // Input Section
                VStack {
                    Text("How many hours do you have?")
                        .font(.headline)
                    
                    Stepper("\(store.targetHours, specifier: "%.1f") Hours",
                            value: $store.targetHours, in: 1...8, step: 0.5)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Action Button
                Button(action: {
                    store.generateOnePlan()
                    showingResult = true
                }) {
                    Text("Solve My Day")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
                .padding()
            }
            .navigationDestination(isPresented: $showingResult) {
                ResultView(plan: store.selectedPlan)
            }
        }
    }
}

#Preview {
    ContentView()
}
