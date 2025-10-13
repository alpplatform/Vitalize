//
//  MyHealthProfileScreen.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct MyHealthProfileScreen: View {
    @Binding var userProfile: UserProfile
    @Environment(\.dismiss) var dismiss
    @State private var showAddCondition = false
    @State private var showRecommendations = false
    
    var body: some View {
        NavigationStack {
            List {
                // User Info Section
                Section(header: Text("Profile")) {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(userProfile.name)
                                .font(.title2)
                                .fontWeight(.semibold)
                            
                            HStack(spacing: 12) {
                                Text("\(userProfile.age) years")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                
                                Text("•")
                                    .foregroundColor(.secondary)
                                
                                Text(userProfile.gender)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.leading, 8)
                    }
                    .padding(.vertical, 8)
                }
                
                // My Conditions Section
                Section(header: Text("My Health Conditions")) {
                    if userProfile.selectedConditions.isEmpty {
                        Text("No conditions added yet")
                            .foregroundColor(.secondary)
                            .italic()
                    } else {
                        ForEach(userProfile.selectedConditions, id: \.self) { condition in
                            HStack {
                                Text(condition)
                                    .foregroundColor(.primary)
                                
                                Spacer()
                                
                                Button(action: {
                                    removeCondition(condition)
                                }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(BorderlessButtonStyle())
                            }
                        }
                    }
                    
                    // Add Condition Button
                    Button(action: {
                        showAddCondition = true
                    }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                            Text("Add Condition")
                                .foregroundColor(.blue)
                        }
                    }
                }
                
                // View Recommendations Button
                if !userProfile.selectedConditions.isEmpty {
                    Section {
                        Button(action: {
                            showRecommendations = true
                        }) {
                            HStack {
                                Spacer()
                                Image(systemName: "heart.text.square.fill")
                                Text("View My Wellness Plan")
                                    .fontWeight(.semibold)
                                Spacer()
                            }
                            .padding(.vertical, 8)
                        }
                    }
                }
            }
            .navigationTitle("My Health Profile")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showAddCondition) {
                AddConditionSheet(userProfile: $userProfile)
            }
            .sheet(isPresented: $showRecommendations) {
                NavigationStack {
                    RecommendationsScreen(userProfile: $userProfile)
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button("Done") {
                                    showRecommendations = false
                                }
                            }
                        }
                }
            }
        }
    }
    
    private func removeCondition(_ condition: String) {
        userProfile.selectedConditions.removeAll { $0 == condition }
        UserDefaultsManager.shared.saveUserProfile(userProfile)
    }
}

struct AddConditionSheet: View {
    @Binding var userProfile: UserProfile
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    
    // Get all conditions across all categories
    var allConditions: [(condition: String, category: String)] {
        HealthCategory.categories.flatMap { category in
            category.conditions.map { (condition: $0, category: category.name) }
        }
    }
    
    // Filter conditions that are not already added
    var availableConditions: [(condition: String, category: String)] {
        allConditions.filter { item in
            !userProfile.selectedConditions.contains(item.condition)
        }
    }
    
    // Filtered conditions based on search
    var filteredConditions: [(condition: String, category: String)] {
        if searchText.isEmpty {
            return availableConditions
        }
        return availableConditions.filter { 
            $0.condition.localizedCaseInsensitiveContains(searchText) ||
            $0.category.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredConditions, id: \.condition) { item in
                    Button(action: {
                        addCondition(item.condition)
                    }) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.condition)
                                .foregroundColor(.primary)
                                .font(.body)
                            
                            Text(item.category)
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Add Condition")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search conditions...")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func addCondition(_ condition: String) {
        if !userProfile.selectedConditions.contains(condition) {
            userProfile.selectedConditions.append(condition)
            UserDefaultsManager.shared.saveUserProfile(userProfile)
        }
        dismiss()
    }
}

#Preview {
    MyHealthProfileScreen(
        userProfile: .constant(
            UserProfile(
                name: "John Doe",
                age: 30,
                gender: "Male",
                selectedConditions: ["Stress & Anxiety", "Low Energy & Fatigue", "Back Pain"]
            )
        )
    )
}

