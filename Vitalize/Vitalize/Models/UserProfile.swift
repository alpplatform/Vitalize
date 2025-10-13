//
//  UserProfile.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import Foundation

struct UserProfile: Codable {
    var name: String
    var age: Int
    var gender: String
    var selectedConditions: [String]
    
    init(name: String = "", age: Int = 0, gender: String = "", selectedConditions: [String] = []) {
        self.name = name
        self.age = age
        self.gender = gender
        self.selectedConditions = selectedConditions
    }
}

