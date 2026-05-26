//
//  ResultView.swift
//  My Bali App 2
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 12/03/26.
//

import SwiftUI

// THE SECOND VIEW
struct ResultView: View {
    let plan: [PlannedItem]?
    
    var body: some View {
        ZStack {
            // 1. YOUR GRADIENT BACKGROUND
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.green.opacity(0.5),
                    Color(red: 0, green: 0.2, blue: 0)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // 2. THE SHINING STARS (Scattered across the background)
            Group {
                ShiningStar(delay: 0.0, x: 50, y: 100)
                ShiningStar(delay: 0.5, x: 300, y: 150)
                ShiningStar(delay: 1.2, x: 100, y: 400)
                ShiningStar(delay: 0.8, x: 250, y: 600)
                ShiningStar(delay: 0.3, x: 180, y: 250)
            }

            // 2. YOUR ORIGINAL LIST
            List {
                if let items = plan {
                    Section("Your Custom Schedule") {
                        ForEach(items) { item in
                            HStack {
                                Text(item.activity.name)
                                Spacer()
                                Text("\(item.minutes) min").bold()
                            }
                        }
                    }
                } else {
                    Text("No perfect match found for that time. Try a different duration!")
                        .foregroundColor(.secondary)
                }
            }
            // 3. ADDED MODIFIERS TO SHOW THE GRADIENT
            .scrollContentBackground(.hidden)
            .navigationTitle("The Result")
        }
    }
}

// --- NEW STAR COMPONENT ---
struct ShiningStar: View {
    @State private var isShining = false
    let delay: Double
    let x: CGFloat
    let y: CGFloat

    var body: some View {
        Image(systemName: "sparkle")
            .foregroundColor(.white)
            .font(.system(size: 24))
            .position(x: x, y: y)
            .opacity(isShining ? 1.0 : 0.1)
            .onAppear {
                withAnimation(
                    Animation.easeInOut(duration: 1.5)
                        .repeatForever(autoreverses: true)
                        .delay(delay)
                ) {
                    isShining = true
                }
            }
    }
}
