//
//  ContentView.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var userProfile: UserProfile = UserProfile()
    @State private var showUserInfo = false
    @State private var navigateToCondition: String?
    @State private var showRecommendations = false
    @EnvironmentObject var deepLinkManager: MainAppDeepLinkManager
    
    var body: some View {
        Group {
            if showUserInfo {
                UserInfoScreen(userProfile: $userProfile, showUserInfo: $showUserInfo)
            } else {
                HealthCategoriesScreen(userProfile: $userProfile)
                    .sheet(isPresented: $showRecommendations) {
                        if let condition = navigateToCondition {
                            NavigationStack {
                                RecommendationsScreen(
                                    userProfile: $userProfile,
                                    specificCondition: condition
                                )
                                .toolbar {
                                    ToolbarItem(placement: .navigationBarTrailing) {
                                        Button("Done") {
                                            showRecommendations = false
                                            navigateToCondition = nil
                                        }
                                    }
                                }
                            }
                        }
                    }
            }
        }
        .onAppear {
            checkUserProfile()
        }
        .onChange(of: deepLinkManager.shouldNavigateToCondition) { oldValue, newValue in
            if newValue, let condition = deepLinkManager.pendingCondition {
                // Handle deep link navigation
                navigateToCondition = condition
                showRecommendations = true
                deepLinkManager.shouldNavigateToCondition = false
            }
        }
    }
    
    private func checkUserProfile() {
        if let savedProfile = UserDefaultsManager.shared.loadUserProfile(),
           !savedProfile.name.isEmpty {
            userProfile = savedProfile
            showUserInfo = false
        } else {
            showUserInfo = true
        }
    }
}

#Preview {
    ContentView()
}
