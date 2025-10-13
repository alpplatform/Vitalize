//
//  UserInfoScreen.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import SwiftUI

struct UserInfoScreen: View {
    @Binding var userProfile: UserProfile
    @Binding var showUserInfo: Bool
    
    @State private var name: String = ""
    @State private var age: String = ""
    @State private var selectedGender: String = "Male"
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    let genders = ["Male", "Female", "Other", "Prefer not to say"]
    
    var body: some View {
        NavigationView {
            Form {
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
                    Button(action: saveUserInfo) {
                        HStack {
                            Spacer()
                            Text("Continue")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("Welcome to Vitalize")
            .navigationBarTitleDisplayMode(.large)
            .alert("Validation Error", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func saveUserInfo() {
        // Validate inputs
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
        
        // Save user profile
        userProfile.name = name
        userProfile.age = ageValue
        userProfile.gender = selectedGender
        
        UserDefaultsManager.shared.saveUserProfile(userProfile)
        
        // Close this screen
        showUserInfo = false
    }
}

#Preview {
    UserInfoScreen(
        userProfile: .constant(UserProfile()),
        showUserInfo: .constant(true)
    )
}

