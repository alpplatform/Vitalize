//
//  MedicalConditionsScreen.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct MedicalConditionsScreen: View {
    let category: HealthCategory
    @Binding var userProfile: UserProfile
    
    @State private var navigateToRecommendations = false
    @State private var selectedCondition: String?
    
    var body: some View {
        List {
            ForEach(category.conditions, id: \.self) { condition in
                Button(action: {
                    selectCondition(condition)
                }) {
                    HStack {
                        Text(condition)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                            .font(.caption)
                    }
                }
            }
        }
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.large)
        .navigationDestination(isPresented: $navigateToRecommendations) {
            if let condition = selectedCondition {
                RecommendationsScreen(
                    userProfile: $userProfile,
                    specificCondition: condition
                )
            }
        }
    }
    
    private func selectCondition(_ condition: String) {
        // Don't auto-add condition - user will add from recommendations screen
        // Just set the selected condition and navigate
        selectedCondition = condition
        navigateToRecommendations = true
    }
}

#Preview {
    NavigationStack {
        MedicalConditionsScreen(
            category: HealthCategory.categories[0],
            userProfile: .constant(UserProfile(name: "John", age: 30, gender: "Male"))
        )
    }
}

