//
//  AppClipView.swift
//  VitalizeAppclip
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI
import StoreKit

struct URLParametersView: View {
    @EnvironmentObject var urlHandler: URLParameterHandler
    @State private var showAppStoreOverlay = false
    
    var body: some View {
        NavigationStack {
            if let condition = urlHandler.healthCondition, urlHandler.hasURL {
                RecommendationsScreen(condition: condition)
            } else if urlHandler.hasURL {
                URLDetailView()
            } else {
                WelcomeView()
            }
        }
        .appStoreOverlay(isPresented: $showAppStoreOverlay) {
            SKOverlay.AppClipConfiguration(position: .bottom)
        }
        .onAppear {
            showAppStoreOverlay = true
        }
    }
}

// Welcome View - Shown when no URL is received
struct WelcomeView: View {
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            
            // Icon
            Image(systemName: "link.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(.blue)
            
            // Title
            VStack(spacing: 12) {
                Text("Vitalize App Clip")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("URL Parameter Display")
                    .font(.title3)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Instructions
            VStack(alignment: .leading, spacing: 16) {
                InstructionRow(
                    number: "1",
                    text: "Scan a QR code or tap a link"
                )
                
                InstructionRow(
                    number: "2",
                    text: "App Clip opens with URL"
                )
                
                InstructionRow(
                    number: "3",
                    text: "View all URL parameters"
                )
            }
            .padding(.horizontal, 32)
            
            Spacer()
            
            // Info
            Text("Waiting for App Clip invocation...")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.bottom, 32)
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InstructionRow: View {
    let number: String
    let text: String
    
    var body: some View {
        HStack(spacing: 16) {
            Text(number)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Color.blue))
            
            Text(text)
                .font(.body)
        }
    }
}

// URL Detail View - Shows all URL parameters
struct URLDetailView: View {
    @EnvironmentObject var urlHandler: URLParameterHandler
    @State private var copiedToClipboard = false
    
    var body: some View {
        List {
            // Header Section
            Section {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text("App Clip Invoked!")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("URL parameters captured successfully")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            }
            .listRowBackground(Color.clear)
            
            // Full URL Section
            Section(header: Text("Complete URL")) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(urlHandler.fullURL)
                        .font(.system(.body, design: .monospaced))
                        .textSelection(.enabled)
                        .padding(.vertical, 8)
                    
                    Button(action: {
                        UIPasteboard.general.string = urlHandler.fullURL
                        copiedToClipboard = true
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            copiedToClipboard = false
                        }
                    }) {
                        HStack {
                            Image(systemName: copiedToClipboard ? "checkmark" : "doc.on.doc")
                            Text(copiedToClipboard ? "Copied!" : "Copy URL")
                        }
                        .font(.caption)
                        .foregroundColor(.blue)
                    }
                }
            }
            
            // URL Components Section
            Section(header: Text("URL Components (\(urlHandler.urlComponents.count))")) {
                if urlHandler.urlComponents.isEmpty {
                    Text("No components found")
                        .foregroundColor(.secondary)
                        .italic()
                } else {
                    ForEach(Array(urlHandler.urlComponents.enumerated()), id: \.offset) { index, component in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(component.key)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .textCase(.uppercase)
                            
                            Text(component.value)
                                .font(.system(.body, design: .monospaced))
                                .textSelection(.enabled)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            
            // Stats Section
            Section(header: Text("Statistics")) {
                HStack {
                    Text("Total Components")
                    Spacer()
                    Text("\(urlHandler.urlComponents.count)")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("URL Length")
                    Spacer()
                    Text("\(urlHandler.fullURL.count) characters")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("Query Parameters")
                    Spacer()
                    let queryCount = urlHandler.urlComponents.filter { $0.key.starts(with: "query.") }.count
                    Text("\(queryCount)")
                        .foregroundColor(.secondary)
                }
            }
            
            // Get Full App Section
            Section {
                VStack(spacing: 16) {
                    Text("Want more features?")
                        .font(.headline)
                    
                    Text("Download the full Vitalize app for comprehensive health and wellness recommendations")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        if let url = URL(string: "https://apps.apple.com/app/idYOUR_APP_ID") {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                            Text("Get Full App")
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
        .navigationTitle("URL Parameters")
        .navigationBarTitleDisplayMode(.large)
    }
}

