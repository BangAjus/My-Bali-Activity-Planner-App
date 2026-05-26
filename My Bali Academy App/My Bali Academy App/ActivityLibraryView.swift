//
//  ActivityPageView.swift
//  My Bali Academy App
//
//  Created by I Gusti Ngurah Bagus Ferry Mahayudha on 10/03/26.
//

import SwiftUI

// MARK: - Library View
struct ActivityLibraryView: View {
    @ObservedObject var store: PlannerStore
    @State private var showingAddSheet = false
    
    var body: some View {
        // Wrapping in NavigationStack here ensures the title shows up and scrolling is smooth
        NavigationStack {
            List {
                Section(header: Text("Your Data Library")) {
                    ForEach(store.availableActivities) { activity in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(activity.name).font(.headline)
                                Text(activity.durations.map { "\($0)m" }.joined(separator: ", "))
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                                        
                            // Manual Delete Button
                            Button(role: .destructive) {
                                if let index = store.availableActivities.firstIndex(where: { $0.id == activity.id }) {
                                    store.availableActivities.remove(at: index)
                                }
                            } label: {
                                Image(systemName: "trash")
                            }
                            .buttonStyle(.borderless)
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .navigationTitle("Library")
            .toolbar {
                Button(action: { showingAddSheet = true }) {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddActivityView(store: store)
            }
        }
    }
    
    func deleteItems(at offsets: IndexSet) {
        store.availableActivities.remove(atOffsets: offsets)
    }
}

// MARK: - Add Activity Sheet
struct AddActivityView: View {
    @ObservedObject var store: PlannerStore
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var selectedFolds: [Int: Bool] = [30: false, 60: false, 90: false, 120: false]
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Activity Name", text: $name)
                Section("Minutes") {
                    ForEach(selectedFolds.keys.sorted(), id: \.self) { mins in
                        Toggle("\(mins) mins", isOn: Binding(
                            get: { selectedFolds[mins] ?? false },
                            set: { selectedFolds[mins] = $0 }
                        ))
                    }
                }
            }
            .navigationTitle("New Activity")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let chosen = selectedFolds.filter { $0.value }.map { $0.key }.sorted()
                        store.availableActivities.append(Activity(name: name, durations: chosen))
                        dismiss()
                    }
                    .disabled(name.isEmpty || !selectedFolds.values.contains(true))
                }
            }
        }
    }
}

// MARK: - FIXED PREVIEW
#Preview {
    // We create a "dummy" store just for the preview to use
    let mockStore = PlannerStore()
    return ActivityLibraryView(store: mockStore)
}
