//
//  HealthCategoriesScreen.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct HealthCategoriesScreen: View {
    @Binding var userProfile: UserProfile
    @State private var selectedCategory: HealthCategory?
    @State private var navigateToConditions = false
    @State private var searchText = ""
    @State private var navigateToRecommendations = false
    @State private var showMyHealthProfile = false
    @State private var selectedCondition: String?
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    // Get all conditions across all categories
    var allConditions: [(condition: String, category: String)] {
        HealthCategory.categories.flatMap { category in
            category.conditions.map { (condition: $0, category: category.name) }
        }
    }
    
    // Filtered conditions based on search
    var filteredConditions: [(condition: String, category: String)] {
        if searchText.isEmpty {
            return []
        }
        return allConditions.filter { $0.condition.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        NavigationStack {
            // Search results or category grid
            VStack(spacing: 0) {
                if searchText.isEmpty {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 20) {
                            ForEach(HealthCategory.categories) { category in
                                CategoryCard(category: category)
                                    .onTapGesture {
                                        selectedCategory = category
                                        navigateToConditions = true
                                    }
                            }
                        }
                        .padding()
                    }
                } else {
                    // Show search results
                    List {
                        ForEach(filteredConditions, id: \.condition) { item in
                            Button(action: {
                                selectCondition(item.condition)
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
                }
            }
            .navigationTitle("Health Conditions")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $searchText, prompt: "Search conditions...")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if !userProfile.selectedConditions.isEmpty {
                        Button(action: { showMyHealthProfile = true }) {
                            HStack(spacing: 6) {
                                Image(systemName: "person.crop.circle.fill")
                                    .font(.system(size: 22))
                                Text("\(userProfile.selectedConditions.count)")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            }
                        }
                    }
                }
            }
            .navigationDestination(isPresented: $navigateToConditions) {
                if let category = selectedCategory {
                    MedicalConditionsScreen(
                        category: category,
                        userProfile: $userProfile
                    )
                }
            }
            .navigationDestination(isPresented: $navigateToRecommendations) {
                if let condition = selectedCondition {
                    RecommendationsScreen(
                        userProfile: $userProfile,
                        specificCondition: condition
                    )
                }
            }
            .sheet(isPresented: $showMyHealthProfile) {
                MyHealthProfileScreen(userProfile: $userProfile)
            }
        }
    }
    
    private func selectCondition(_ condition: String) {
        // Don't auto-add condition - user will add from recommendations screen
        // Clear search, set selected condition, and navigate to recommendations
        searchText = ""
        selectedCondition = condition
        navigateToRecommendations = true
    }
}

struct CategoryCard: View {
    let category: HealthCategory
    
    var body: some View {
        VStack(spacing: 12) {
            Text(category.emoji)
                .font(.system(size: 50))
            
            Text(category.name)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 160)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .gray.opacity(0.2), radius: 8, x: 0, y: 4)
        )
    }
}

#Preview {
    HealthCategoriesScreen(userProfile: .constant(UserProfile(name: "John", age: 30, gender: "Male")))
}

