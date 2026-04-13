//
//  UserDefaultsManager.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let userProfileKey = "userProfile"
    private let appGroupID = "group.com.vitalizecare.Vitalize"

    private init() {}

    func saveUserProfile(_ profile: UserProfile) {
        if let encoded = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(encoded, forKey: userProfileKey)
            UserDefaults(suiteName: appGroupID)?.set(encoded, forKey: userProfileKey)
        }
    }

    func loadUserProfile() -> UserProfile? {
        if let data = UserDefaults.standard.data(forKey: userProfileKey),
           let profile = try? JSONDecoder().decode(UserProfile.self, from: data),
           !profile.name.isEmpty {
            return profile
        }

        // Fall back to shared App Group (data saved by the App Clip)
        if let defaults = UserDefaults(suiteName: appGroupID),
           let data = defaults.data(forKey: userProfileKey),
           let profile = try? JSONDecoder().decode(UserProfile.self, from: data),
           !profile.name.isEmpty {
            // Migrate to standard UserDefaults so subsequent reads are fast
            UserDefaults.standard.set(data, forKey: userProfileKey)
            return profile
        }

        return nil
    }

    func hasUserProfile() -> Bool {
        if let profile = loadUserProfile(), !profile.name.isEmpty {
            return true
        }
        return false
    }

    func clearUserProfile() {
        UserDefaults.standard.removeObject(forKey: userProfileKey)
        UserDefaults(suiteName: appGroupID)?.removeObject(forKey: userProfileKey)
    }
}

