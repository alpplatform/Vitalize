# Vitalize - Natural Health & Wellness App

A comprehensive iOS app that suggests natural supplements, activities, meditation practices, and Ayurvedic remedies based on your health conditions.

## Features

### 📱 Screen Flow

1. **User Info Screen** (First Launch Only)
   - Collects user name, age, and gender
   - Only shown on first launch or if user data is not saved
   - Data persists using UserDefaults

2. **Health Categories Grid** (Home Screen)
   - **🔍 Search Bar**: Search across ALL health conditions from all categories
     - Real-time search results with category labels
     - Tap any search result to instantly view recommendations
   - **👤 My Health Profile Card**: Quick access to your tracked conditions
     - Shows count of conditions you're tracking
     - Tap to manage your health profile
   - **6 Category Cards** in a beautiful 2-column grid:
     - 🤕 Acute Illnesses & Injuries
     - 🩺 Chronic Medical Conditions
     - ✨ Dermatological & Integumentary Issues
     - 🔋 Hormonal & Systemic Vitality
     - 👀 Localized Ailments
     - 🤰 Life-Stage Conditions

3. **Medical Conditions List**
   - Simple list of selectable text items
   - Each category contains 10-15 specific conditions
   - Tap any condition to instantly view recommendations
   - Selections automatically save to your profile

4. **My Health Profile Screen** 🆕
   - View your personal information (name, age, gender)
   - See all your tracked health conditions
   - **Add conditions**: Search and add new conditions to track
   - **Remove conditions**: Tap trash icon to remove conditions
   - **View Wellness Plan**: See combined recommendations for all your conditions

5. **Wellness Plan (Recommendations)**
   - Displays personalized recommendations based on selected conditions
   - 5 collapsible sections:
     - 🥗 Natural Supplements (vitamins, minerals from food sources)
     - 🏃 Activities & Exercise (walking, yoga, stretching, swimming)
     - 🧘 Meditation & Mindfulness practices
     - 😴 Sleep & Routine recommendations
     - 🌿 Ayurvedic Supplements & Practices
   - Each section expands to show detailed recommendations

## Project Structure

```
Vitalize/
├── Models/
│   ├── UserProfile.swift          # User data model
│   ├── HealthCategory.swift       # Health categories and conditions
│   └── HealthRecommendations.swift # Condition-specific recommendations
├── Services/
│   └── UserDefaultsManager.swift  # Data persistence
├── Views/
│   ├── UserInfoScreen.swift       # Screen 1: User registration
│   ├── HealthCategoriesScreen.swift # Screen 2: Category grid with search
│   ├── MedicalConditionsScreen.swift # Screen 3: Condition selection
│   ├── MyHealthProfileScreen.swift # Health profile management
│   └── RecommendationsScreen.swift # Screen 4: Wellness plan
├── ContentView.swift              # Main app coordinator
└── VitalizeApp.swift             # App entry point
```

## How to Run

1. Open `Vitalize.xcodeproj` in Xcode
2. Select a simulator or physical device
3. Press `Cmd + R` to build and run

## Key Implementation Details

### Data Persistence
- User profile data is saved using `UserDefaults`
- Data persists across app launches
- First-time users see the registration screen
- Returning users go directly to the health categories

### Navigation
- Uses SwiftUI's `NavigationStack` for modern navigation
- Seamless flow between screens
- "View Plan" button appears after selecting conditions
- "Done" button saves selections and returns to previous screen

### UI/UX Features
- **Universal Search**: Search across all 70+ health conditions
- **My Health Profile**: Central hub to manage all your conditions
- **Quick Navigation**: Tap any condition to instantly see recommendations
- **Condition-Specific Recommendations**: 30+ conditions with tailored wellness plans
- **Intelligent Recommendations**: Combines advice for multiple conditions
- Clean, modern design with shadows and rounded corners
- Emoji icons for visual appeal
- Form validation for user input
- Alert messages for validation errors
- Collapsible sections for organized information display
- Easy add/remove conditions from your profile

### Condition-Specific Recommendations

The app includes detailed, personalized recommendations for 30+ common health conditions:

**Acute Illnesses**: Common Cold, Flu, Fever, Headache  
**Chronic Conditions**: Diabetes, Hypertension, Asthma, Arthritis  
**Skin Issues**: Acne, Eczema, Hair Loss  
**Mental Health**: Stress & Anxiety, Depression, Low Energy & Fatigue  
**Physical Issues**: Back Pain, Joint Pain, Eye Strain  
**Life Stages**: Pregnancy, Menopause, Bone Health (Osteoporosis)  
**Weight Management**: Weight Gain, Weight Loss

Each condition includes specific guidance for:
- 🥗 Natural supplements from food sources
- 🏃 Targeted exercises and activities
- 🧘 Meditation and breathing techniques
- 😴 Sleep and routine adjustments
- 🌿 Ayurvedic remedies and practices

## Next Steps / Future Enhancements

- AI-powered personalized recommendations based on selected conditions
- Integration with health tracking APIs
- Reminders and notifications for activities
- Progress tracking and health journal
- Social features to share wellness plans
- Integration with nutritional databases
- Custom meal planning based on recommendations

## Requirements

- iOS 18.2+
- Xcode 16.2+
- Swift 5.0+

---

Built with ❤️ using SwiftUI

