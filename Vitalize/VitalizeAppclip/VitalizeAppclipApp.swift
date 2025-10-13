//
//  VitalizeAppclipApp.swift
//  VitalizeAppclip
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

@main
struct VitalizeAppclipApp: App {
    @StateObject private var urlHandler = URLParameterHandler()
    
    var body: some Scene {
        WindowGroup {
            URLParametersView()
                .environmentObject(urlHandler)
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { userActivity in
                    guard let url = userActivity.webpageURL else { return }
                    urlHandler.handleURL(url: url)
                }
                .onOpenURL { url in
                    urlHandler.handleURL(url: url)
                }
        }
    }
}

// URL Parameter Handler - Standalone, no dependencies
class URLParameterHandler: ObservableObject {
    @Published var fullURL: String = ""
    @Published var urlComponents: [(key: String, value: String)] = []
    @Published var hasURL: Bool = false
    @Published var healthCondition: String? = nil
    
    func handleURL(url: URL) {
        fullURL = url.absoluteString
        hasURL = true
        
        var components: [(key: String, value: String)] = []
        
        if let urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: true) {
            // Parse scheme
            if let scheme = urlComponents.scheme {
                components.append(("scheme", scheme))
            }
            
            // Parse host
            if let host = urlComponents.host {
                components.append(("host", host))
            }
            
            // Parse port
            if let port = urlComponents.port {
                components.append(("port", String(port)))
            }
            
            // Parse path
            if !urlComponents.path.isEmpty {
                components.append(("path", urlComponents.path))
            }
            
            // Parse query parameters - look for health condition
            if let queryItems = urlComponents.queryItems {
                for item in queryItems {
                    let decodedValue = item.value?.removingPercentEncoding ?? item.value ?? ""
                    components.append(("query.\(item.name)", decodedValue))
                    
                    // Extract health condition from 'name' or 'condition' parameter
                    if item.name == "name" || item.name == "condition" {
                        self.healthCondition = decodedValue
                    }
                }
            }
            
            // Parse fragment
            if let fragment = urlComponents.fragment {
                components.append(("fragment", fragment))
            }
        }
        
        self.urlComponents = components
    }
}
