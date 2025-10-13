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
    
    private init() {}
    
    func saveUserProfile(_ profile: UserProfile) {
        if let encoded = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(encoded, forKey: userProfileKey)
        }
    }
    
    func loadUserProfile() -> UserProfile? {
        if let data = UserDefaults.standard.data(forKey: userProfileKey),
           let profile = try? JSONDecoder().decode(UserProfile.self, from: data) {
            return profile
        }
        return nil
    }
    
    func hasUserProfile() -> Bool {
        return loadUserProfile() != nil && loadUserProfile()?.name.isEmpty == false
    }
    
    func clearUserProfile() {
        UserDefaults.standard.removeObject(forKey: userProfileKey)
    }
}

