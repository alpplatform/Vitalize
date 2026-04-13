//
//  AppClipView.swift
//  VitalizeAppclip
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI
import StoreKit

private let appGroupID = "group.com.vitalizecare.Vitalize"
private let sharedProfileKey = "userProfile"

// Matches the main app's UserProfile so JSONDecoder works seamlessly on both sides
struct AppClipUserProfile: Codable {
    var name: String = ""
    var age: Int = 0
    var gender: String = ""
    var selectedConditions: [String] = []
}

// MARK: - Root View

struct URLParametersView: View {
    @EnvironmentObject var urlHandler: URLParameterHandler
    @State private var showAppStoreOverlay = false
    @State private var hasCompletedUserInfo = false

    var body: some View {
        NavigationStack {
            if !hasCompletedUserInfo {
                AppClipUserInfoView(hasCompletedUserInfo: $hasCompletedUserInfo)
            } else if let condition = urlHandler.healthCondition, urlHandler.hasURL {
                RecommendationsScreen(condition: condition)
            } else {
                DataSavedConfirmationView()
            }
        }
        .appStoreOverlay(isPresented: $showAppStoreOverlay) {
            SKOverlay.AppClipConfiguration(position: .bottom)
        }
        .onAppear {
            if let defaults = UserDefaults(suiteName: appGroupID),
               let data = defaults.data(forKey: sharedProfileKey),
               let profile = try? JSONDecoder().decode(AppClipUserProfile.self, from: data),
               !profile.name.isEmpty {
                hasCompletedUserInfo = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                showAppStoreOverlay = true
            }
        }
    }
}

// MARK: - User Info Form

struct AppClipUserInfoView: View {
    @Binding var hasCompletedUserInfo: Bool

    @State private var name = ""
    @State private var age = ""
    @State private var selectedGender = "Male"
    @State private var showAlert = false
    @State private var alertMessage = ""

    private let genders = ["Male", "Female", "Other", "Prefer not to say"]

    var body: some View {
        Form {
            Section {
                VStack(spacing: 12) {
                    Image(systemName: "heart.circle.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.pink)

                    Text("Welcome to Vitalize")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Tell us about yourself so we can personalize your experience. This data transfers to the full app automatically.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
            }
            .listRowBackground(Color.clear)

            Section(header: Text("Personal Information")) {
                TextField("Name", text: $name)
                    .textContentType(.name)

                TextField("Age", text: $age)
                    .keyboardType(.numberPad)

                Picker("Gender", selection: $selectedGender) {
                    ForEach(genders, id: \.self) { gender in
                        Text(gender).tag(gender)
                    }
                }
                .pickerStyle(.menu)
            }

            Section {
                Button(action: saveProfile) {
                    HStack {
                        Spacer()
                        Image(systemName: "arrow.right.circle.fill")
                        Text("Save & Continue")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
            } footer: {
                Text("Your profile will be available in the full app once installed.")
                    .font(.caption)
            }
        }
        .navigationTitle("Get Started")
        .navigationBarTitleDisplayMode(.large)
        .alert("Please check your input", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }

    private func saveProfile() {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertMessage = "Please enter your name"
            showAlert = true
            return
        }

        guard let ageValue = Int(age), ageValue > 0, ageValue < 150 else {
            alertMessage = "Please enter a valid age"
            showAlert = true
            return
        }

        let profile = AppClipUserProfile(
            name: name.trimmingCharacters(in: .whitespaces),
            age: ageValue,
            gender: selectedGender,
            selectedConditions: []
        )

        if let defaults = UserDefaults(suiteName: appGroupID),
           let encoded = try? JSONEncoder().encode(profile) {
            defaults.set(encoded, forKey: sharedProfileKey)
        }

        hasCompletedUserInfo = true
    }
}

// MARK: - Confirmation after saving

struct DataSavedConfirmationView: View {
    private var savedProfile: AppClipUserProfile? {
        guard let defaults = UserDefaults(suiteName: appGroupID),
              let data = defaults.data(forKey: sharedProfileKey),
              let profile = try? JSONDecoder().decode(AppClipUserProfile.self, from: data)
        else { return nil }
        return profile
    }

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            VStack(spacing: 8) {
                if let profile = savedProfile {
                    Text("Welcome, \(profile.name)!")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("\(profile.gender) · Age \(profile.age)")
                        .font(.title3)
                        .foregroundColor(.secondary)
                } else {
                    Text("You're All Set!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }
            }

            VStack(spacing: 12) {
                Text("Your profile is saved and ready to transfer.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Label("Install the full app below — your data will be there automatically.", systemImage: "arrow.down.app.fill")
                    .font(.callout)
                    .fontWeight(.medium)
                    .foregroundColor(.blue)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32)

            Spacer()
            Spacer()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}
