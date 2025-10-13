//
//  VitalizeApp.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

@main
struct VitalizeApp: App {
    @StateObject private var deepLinkManager = MainAppDeepLinkManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(deepLinkManager)
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { userActivity in
                    guard let url = userActivity.webpageURL else { return }
                    deepLinkManager.handleDeepLink(url: url)
                }
                .onOpenURL { url in
                    deepLinkManager.handleDeepLink(url: url)
                }
        }
    }
}

// Main App Deep Link Manager
class MainAppDeepLinkManager: ObservableObject {
    @Published var pendingCondition: String?
    @Published var shouldNavigateToCondition = false
    
    func handleDeepLink(url: URL) {
        // Parse URL for health condition parameter
        // Expected format: vitalize://condition?name=Diabetes
        // Or: https://vitalize.app/condition?name=Diabetes
        
        if let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
           let queryItems = components.queryItems {
            
            // Look for 'name' parameter
            if let conditionName = queryItems.first(where: { $0.name == "name" })?.value {
                let decodedCondition = conditionName.replacingOccurrences(of: "+", with: " ")
                                                   .removingPercentEncoding ?? conditionName
                pendingCondition = decodedCondition
                shouldNavigateToCondition = true
            }
        }
    }
}
