//
//  RecommendationsScreen.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct RecommendationsScreen: View {
    @Binding var userProfile: UserProfile
    var specificCondition: String? = nil
    @State private var showAddedAlert = false
    
    var recommendations: HealthRecommendation {
        if let condition = specificCondition {
            return HealthRecommendationsManager.shared.getRecommendations(for: condition)
        } else {
            return HealthRecommendationsManager.shared.getCombinedRecommendations(for: userProfile.selectedConditions)
        }
    }
    
    var sources: [Citation] {
        return HealthRecommendationsManager.shared.referenceSources
    }
    
    var navigationTitle: String {
        if let condition = specificCondition {
            return condition
        }
        return "Your Wellness Plan"
    }
    
    var isConditionInProfile: Bool {
        if let condition = specificCondition {
            return userProfile.selectedConditions.contains(condition)
        }
        return false
    }
    
    var body: some View {
        List {
            // Medical Disclaimer
            Section {
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(.blue)
                        .font(.title3)
                    Text("This information is for educational purposes only and is not a substitute for professional medical advice, diagnosis, or treatment. Always consult a qualified healthcare provider before making health decisions.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            }
            
            // Symptoms section (only when viewing specific condition)
            if let _ = specificCondition, !recommendations.symptoms.isEmpty {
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
            
            // Add to Profile button (only when viewing specific condition from medical screen)
            if let _ = specificCondition, !isConditionInProfile {
                Section {
                    Button(action: {
                        addConditionToProfile()
                    }) {
                        HStack {
                            Spacer()
                            Image(systemName: "plus.circle.fill")
                            Text("Add to My Health Profile")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                        .padding(.vertical, 8)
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
            
            // Sources & References
            if !sources.isEmpty {
                SourcesSection(sources: sources)
            }
        }
        .navigationTitle(navigationTitle)
        .navigationBarTitleDisplayMode(.large)
        .alert("Added to Profile", isPresented: $showAddedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            if let condition = specificCondition {
                Text("\(condition) has been added to your health profile")
            }
        }
    }
    
    private func addConditionToProfile() {
        if let condition = specificCondition, !userProfile.selectedConditions.contains(condition) {
            userProfile.selectedConditions.append(condition)
            UserDefaultsManager.shared.saveUserProfile(userProfile)
            showAddedAlert = true
        }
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
    @State private var isExpanded = false // Start collapsed
    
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

struct SourcesSection: View {
    let sources: [Citation]
    @State private var isExpanded = false

    var body: some View {
        Section {
            DisclosureGroup(
                isExpanded: $isExpanded,
                content: {
                    ForEach(sources) { citation in
                        if let url = URL(string: citation.url) {
                            Link(destination: url) {
                                HStack(alignment: .top, spacing: 12) {
                                    Image(systemName: "link")
                                        .foregroundColor(.blue)
                                        .font(.caption)
                                        .padding(.top, 2)
                                    Text(citation.title)
                                        .font(.subheadline)
                                        .foregroundColor(.blue)
                                        .underline()
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                },
                label: {
                    HStack {
                        Image(systemName: "book.closed.fill")
                            .foregroundColor(.blue)
                        Text("Sources & References")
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
        RecommendationsScreen(
            userProfile: .constant(
                UserProfile(
                    name: "John",
                    age: 30,
                    gender: "Male",
                    selectedConditions: ["Stress & Anxiety", "Low Energy & Fatigue"]
                )
            )
        )
    }
}

