//
//  HealthCategory.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import Foundation

struct HealthCategory: Identifiable {
    let id = UUID()
    let name: String
    let emoji: String
    let conditions: [String]
}

extension HealthCategory {
    static let categories = [
        HealthCategory(
            name: "Acute Illnesses & Injuries",
            emoji: "🤕",
            conditions: [
                "Common Cold",
                "Flu (Influenza)",
                "Fever",
                "Cough",
                "Sore Throat",
                "Body Aches",
                "Headache",
                "Sprains & Strains",
                "Minor Cuts & Wounds",
                "Food Poisoning",
                "Allergic Reactions"
            ]
        ),
        HealthCategory(
            name: "Chronic Medical Conditions",
            emoji: "🩺",
            conditions: [
                "Diabetes",
                "Hypertension (High Blood Pressure)",
                "Heart Disease",
                "Asthma",
                "COPD",
                "Arthritis",
                "Chronic Fatigue Syndrome",
                "Fibromyalgia",
                "Thyroid Disorders",
                "Anemia",
                "High Cholesterol",
                "Kidney Disease",
                "Liver Disease",
                "Autoimmune Disorders"
            ]
        ),
        HealthCategory(
            name: "Dermatological & Integumentary Issues",
            emoji: "✨",
            conditions: [
                "Acne",
                "Eczema",
                "Psoriasis",
                "Dry Skin",
                "Oily Skin",
                "Dark Circles",
                "Wrinkles & Fine Lines",
                "Hair Loss",
                "Dandruff",
                "Nail Problems",
                "Skin Rashes",
                "Sunburn"
            ]
        ),
        HealthCategory(
            name: "Hormonal & Systemic Vitality",
            emoji: "🔋",
            conditions: [
                "Low Energy & Fatigue",
                "Poor Sleep Quality",
                "Stress & Anxiety",
                "Depression",
                "Mood Swings",
                "Low Libido",
                "Erectile Dysfunction",
                "PCOS (Polycystic Ovary Syndrome)",
                "Menstrual Irregularities",
                "Menopausal Symptoms",
                "Weight Gain",
                "Weight Loss Issues",
                "Weak Immunity"
            ]
        ),
        HealthCategory(
            name: "Localized Ailments",
            emoji: "👀",
            conditions: [
                "Eye Strain",
                "Dry Eyes",
                "Poor Vision",
                "Ear Infections",
                "Hearing Issues",
                "Dental Problems",
                "Gum Disease",
                "Bad Breath",
                "Joint Pain",
                "Muscle Pain",
                "Back Pain",
                "Neck Pain",
                "Sciatica"
            ]
        ),
        HealthCategory(
            name: "Life-Stage Conditions",
            emoji: "🤰",
            conditions: [
                "Pregnancy",
                "Postpartum Care",
                "Lactation Issues",
                "Child Growth & Development",
                "Adolescent Health",
                "Senior Health",
                "Bone Health (Osteoporosis)",
                "Cognitive Decline",
                "Memory Issues"
            ]
        )
    ]
}

