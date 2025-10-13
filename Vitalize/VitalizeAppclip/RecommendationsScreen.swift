//
//  RecommendationsScreen.swift
//  VitalizeAppclip
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct RecommendationsScreen: View {
    let condition: String
    
    var recommendations: HealthRecommendation {
        return HealthRecommendationsManager.shared.getRecommendations(for: condition)
    }
    
    var body: some View {
        List {
            // Symptoms section
            if !recommendations.symptoms.isEmpty {
                Section(header: Text("Common Symptoms")) {
                    ForEach(recommendations.symptoms, id: \.self) { symptom in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "circle.fill")
                                .font(.system(size: 6))
                                .foregroundColor(.red)
                                .padding(.top, 6)
                            Text(symptom)
                                .font(.body)
                        }
                    }
                }
            }
            
            // Recommendations Sections
            if !recommendations.supplements.isEmpty {
                RecommendationSection(
                    title: "Natural Supplements 🥗",
                    icon: "leaf.fill",
                    items: recommendations.supplements
                )
            }
            
            if !recommendations.activities.isEmpty {
                RecommendationSection(
                    title: "Activities & Exercise 🏃",
                    icon: "figure.walk",
                    items: recommendations.activities
                )
            }
            
            if !recommendations.meditation.isEmpty {
                RecommendationSection(
                    title: "Meditation & Mindfulness 🧘",
                    icon: "sparkles",
                    items: recommendations.meditation
                )
            }
            
            if !recommendations.sleepRoutine.isEmpty {
                RecommendationSection(
                    title: "Sleep & Routine 😴",
                    icon: "moon.stars.fill",
                    items: recommendations.sleepRoutine
                )
            }
            
            if !recommendations.ayurvedic.isEmpty {
                RecommendationSection(
                    title: "Ayurvedic Supplements & Practices 🌿",
                    icon: "wind",
                    items: recommendations.ayurvedic
                )
            }
            
            // Care section - What to avoid and warning symptoms
            if !recommendations.care.isEmpty {
                CareSection(
                    items: recommendations.care
                )
            }
            
            // Call to Action for Full App
            Section {
                VStack(spacing: 16) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 40))
                        .foregroundColor(.blue)
                    
                    Text("Get the Full Vitalize App")
                        .font(.headline)
                        .fontWeight(.bold)
                    
                    Text("Track your health profile, save multiple conditions, and get personalized wellness plans")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        // Open full app
                        if let url = URL(string: "vitalize://") {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                            Text("Download Full App")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                }
                .padding(.vertical, 8)
            }
        }
        .navigationTitle(condition)
        .navigationBarTitleDisplayMode(.large)
    }
}

struct RecommendationSection: View {
    let title: String
    let icon: String
    let items: [String]
    @State private var isExpanded = false
    
    var body: some View {
        Section {
            DisclosureGroup(
                isExpanded: $isExpanded,
                content: {
                    ForEach(items, id: \.self) { item in
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.caption)
                                .padding(.top, 2)
                            
                            Text(item)
                                .font(.body)
                        }
                        .padding(.vertical, 4)
                    }
                },
                label: {
                    HStack {
                        Image(systemName: icon)
                            .foregroundColor(.blue)
                        Text(title)
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                }
            )
        }
    }
}

// Care Section - Consistent styling with other sections
struct CareSection: View {
    let items: [String]
    @State private var isExpanded = false
    
    var body: some View {
        Section {
            DisclosureGroup(
                isExpanded: $isExpanded,
                content: {
                    ForEach(items, id: \.self) { item in
                        HStack(alignment: .top, spacing: 12) {
                            // Different icons for warnings vs emergency (keep color coding for importance)
                            if item.contains("🚨") {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)
                                    .font(.caption)
                                    .padding(.top, 2)
                            } else {
                                Image(systemName: "hand.raised.fill")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                                    .padding(.top, 2)
                            }
                            
                            Text(item)
                                .font(.body)
                        }
                        .padding(.vertical, 4)
                    }
                },
                label: {
                    HStack {
                        Image(systemName: "exclamationmark.shield")
                            .foregroundColor(.blue)
                        Text("Important Care Guidelines ⚠️")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                }
            )
        }
    }
}

#Preview {
    NavigationStack {
        RecommendationsScreen(condition: "Diabetes")
    }
}

