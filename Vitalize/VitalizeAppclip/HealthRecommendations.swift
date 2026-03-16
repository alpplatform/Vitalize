//
//  HealthRecommendations.swift
//  Vitalize
//
//  Created by Abhishek N C on 10/10/25.
//

import Foundation

struct Citation: Identifiable {
    let id = UUID()
    let title: String
    let url: String
}

struct HealthRecommendation: Codable {
    var symptoms: [String]
    var supplements: [String]
    var activities: [String]
    var meditation: [String]
    var sleepRoutine: [String]
    var ayurvedic: [String]
    var care: [String] // Foods/activities to avoid & warning symptoms
}

class HealthRecommendationsManager {
    static let shared = HealthRecommendationsManager()
    
    private init() {}
    
    // Get recommendations for a specific condition
    func getRecommendations(for condition: String) -> HealthRecommendation {
        return conditionRecommendations[condition] ?? defaultRecommendations
    }
    
    // Get combined recommendations for multiple conditions
    func getCombinedRecommendations(for conditions: [String]) -> HealthRecommendation {
        if conditions.isEmpty {
            return defaultRecommendations
        }
        
        var combined = HealthRecommendation(
            symptoms: [],
            supplements: [],
            activities: [],
            meditation: [],
            sleepRoutine: [],
            ayurvedic: [],
            care: []
        )
        
        // Collect all unique recommendations from all conditions
        for condition in conditions {
            let rec = getRecommendations(for: condition)
            combined.symptoms.append(contentsOf: rec.symptoms)
            combined.supplements.append(contentsOf: rec.supplements)
            combined.activities.append(contentsOf: rec.activities)
            combined.meditation.append(contentsOf: rec.meditation)
            combined.sleepRoutine.append(contentsOf: rec.sleepRoutine)
            combined.ayurvedic.append(contentsOf: rec.ayurvedic)
            combined.care.append(contentsOf: rec.care)
        }
        
        // Remove duplicates while preserving order
        combined.symptoms = Array(NSOrderedSet(array: combined.symptoms)) as! [String]
        combined.supplements = Array(NSOrderedSet(array: combined.supplements)) as! [String]
        combined.activities = Array(NSOrderedSet(array: combined.activities)) as! [String]
        combined.meditation = Array(NSOrderedSet(array: combined.meditation)) as! [String]
        combined.sleepRoutine = Array(NSOrderedSet(array: combined.sleepRoutine)) as! [String]
        combined.ayurvedic = Array(NSOrderedSet(array: combined.ayurvedic)) as! [String]
        combined.care = Array(NSOrderedSet(array: combined.care)) as! [String]
        
        return combined
    }
    
    // Default recommendations
    private let defaultRecommendations = HealthRecommendation(
        symptoms: [],
        supplements: [
            "Vitamin D from sunlight exposure (15-20 minutes daily)",
            "Omega-3 from fatty fish (salmon, mackerel)",
            "Vitamin C from citrus fruits, bell peppers",
            "Zinc from pumpkin seeds, chickpeas"
        ],
        activities: [
            "Morning walk - 30 minutes daily",
            "Stretching exercises - 15 minutes daily",
            "Deep breathing exercises - 10 minutes daily"
        ],
        meditation: [
            "Morning meditation - 10-15 minutes",
            "Mindful breathing - 5 minutes, 3 times daily"
        ],
        sleepRoutine: [
            "Sleep schedule: 10 PM - 6 AM",
            "No screens 1 hour before bed",
            "Keep bedroom cool (65-68°F)"
        ],
        ayurvedic: [
            "Turmeric milk (Haldi doodh) - anti-inflammatory",
            "Tulsi (Holy Basil) tea - immunity booster"
        ],
        care: [
            "Avoid excessive processed foods",
            "Stay hydrated throughout the day",
            "Monitor for any unusual symptoms"
        ]
    )
    
    // Condition-specific recommendations
    private let conditionRecommendations: [String: HealthRecommendation] = [
        // Acute Illnesses & Injuries
        "Common Cold": HealthRecommendation(
            symptoms: [
                "Runny or stuffy nose",
                "Sneezing",
                "Sore throat",
                "Mild cough",
                "Mild body aches",
                "Mild fatigue",
                "Low-grade fever (rare)"
            ],
            supplements: [
                "Vitamin C from oranges, lemons, bell peppers (500-1000mg daily)",
                "Zinc from pumpkin seeds, chickpeas (8-11mg daily)",
                "Ginger tea with honey - 3 times daily",
                "Warm water with lemon throughout the day",
                "Garlic (raw or cooked) - natural antibiotic"
            ],
            activities: [
                "Rest and limit physical activity",
                "Steam inhalation with eucalyptus - 2-3 times daily",
                "Gentle neck stretches (Greeva Sanchalana) to relieve congestion",
                "Warm compress on sinuses",
                "Stay warm and avoid cold drafts",
                "Light walking indoors if feeling better"
            ],
            meditation: [
                "Nadi Shodhana (Alternate Nostril Breathing) - clears nasal passages",
                "Bhramari Pranayama (Bee Breath) - relieves sinus pressure",
                "Ujjayi Breath (Ocean Breath) - soothes throat",
                "Vishuddha Chakra focus (Throat Chakra) - for sore throat",
                "Relaxation meditation to boost immune system"
            ],
            sleepRoutine: [
                "Sleep 8-9 hours to support immune recovery",
                "Elevate head while sleeping to ease breathing",
                "Warm bath before bed with eucalyptus oil",
                "Avoid dairy before sleep (increases mucus)"
            ],
            ayurvedic: [
                "Tulsi (Holy Basil) tea - 3 times daily",
                "Turmeric milk before bed - anti-inflammatory",
                "Triphala powder for detoxification",
                "Honey with ginger juice",
                "Kadha (herbal decoction) with tulsi, ginger, black pepper"
            ],
            care: [
                "⚠️ AVOID: Dairy products (increase mucus production)",
                "⚠️ AVOID: Cold drinks and ice cream",
                "⚠️ AVOID: Fried and oily foods",
                "⚠️ AVOID: Exposure to cold air and drafts",
                "⚠️ AVOID: Strenuous exercise",
                "🚨 SEEK HELP IF: Fever above 103°F persists",
                "🚨 SEEK HELP IF: Symptoms worsen after 3-4 days",
                "🚨 SEEK HELP IF: Difficulty breathing or chest pain",
                "🚨 SEEK HELP IF: Severe sore throat with difficulty swallowing"
            ]
        ),
        
        "Flu (Influenza)": HealthRecommendation(
            symptoms: [
                "High fever (100-104°F)",
                "Severe body aches",
                "Extreme fatigue",
                "Dry cough",
                "Headache",
                "Chills and sweats",
                "Sore throat",
                "Nasal congestion"
            ],
            supplements: [
                "Vitamin C - 1000mg daily for immune support",
                "Zinc lozenges - within 24 hours of symptoms",
                "Elderberry syrup - antiviral properties",
                "Bone broth for electrolytes and nutrients",
                "Vitamin D3 - 2000-4000 IU daily"
            ],
            activities: [
                "Complete rest for 5-7 days",
                "Stay hydrated - 10-12 glasses of water daily",
                "Steam inhalation with eucalyptus",
                "Warm compress on chest and back",
                "Avoid all strenuous activities",
                "Gentle walking after fever subsides (48hrs fever-free)"
            ],
            meditation: [
                "Ujjayi Pranayama (Ocean Breath) - gentle, soothing",
                "Anulom Vilom - only when fever subsides",
                "Prana Mudra (Life Force) - boosts immunity",
                "Anahata Chakra focus (Heart) - strengthens respiratory system",
                "Guided visualization for healing and recovery"
            ],
            sleepRoutine: [
                "Sleep 9-10 hours during acute phase",
                "Nap during day as needed",
                "Keep room humid with humidifier",
                "Warm compress on forehead if feverish"
            ],
            ayurvedic: [
                "Tulsi and ginger tea with honey",
                "Turmeric and black pepper in warm milk",
                "Amla (Indian gooseberry) for vitamin C",
                "Giloy (Tinospora cordifolia) - immunity booster",
                "Oil pulling with sesame oil to reduce bacteria"
            ],
            care: [
                "⚠️ AVOID: Cold and frozen foods",
                "⚠️ AVOID: Heavy, oily, fried foods",
                "⚠️ AVOID: Dairy products during acute phase",
                "⚠️ AVOID: Alcohol and smoking",
                "⚠️ AVOID: Going outside in cold weather",
                "🚨 SEEK HELP IF: Fever above 104°F or lasting >5 days",
                "🚨 SEEK HELP IF: Difficulty breathing or chest pain",
                "🚨 SEEK HELP IF: Persistent vomiting or inability to keep fluids down",
                "🚨 SEEK HELP IF: Confusion, severe dizziness, or seizures",
                "🚨 SEEK HELP IF: Symptoms improve then suddenly worsen"
            ]
        ),
        
        "Fever": HealthRecommendation(
            symptoms: [
                "Elevated body temperature (>100.4°F)",
                "Sweating and chills",
                "Headache",
                "Muscle aches",
                "Loss of appetite",
                "Irritability",
                "Dehydration",
                "Weakness"
            ],
            supplements: [
                "Hydration - coconut water, ORS, clear soups",
                "Vitamin C from fresh fruit juices",
                "Light, easily digestible foods",
                "Avoid heavy meals and dairy"
            ],
            activities: [
                "Complete bed rest",
                "Sponge bath with lukewarm water",
                "Stay in cool, well-ventilated room",
                "Monitor temperature every 4 hours"
            ],
            meditation: [
                "Calm breathing to reduce stress",
                "Visualization of cooling energy",
                "Body relaxation techniques"
            ],
            sleepRoutine: [
                "Sleep as much as needed",
                "Light cotton clothing and bedding",
                "Cool compress on forehead",
                "Keep room temperature comfortable"
            ],
            ayurvedic: [
                "Tulsi tea to reduce fever naturally",
                "Coriander water (boiled and cooled)",
                "Ginger and honey mixture",
                "Raisins soaked in water",
                "Sandalwood paste on forehead (external)"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Headache": HealthRecommendation(
            symptoms: [
                "Dull, aching head pain",
                "Tightness or pressure across forehead",
                "Tenderness on scalp, neck, or shoulders",
                "Sensitivity to light or sound (migraines)",
                "Nausea (migraines)",
                "Visual disturbances (migraines)"
            ],
            supplements: [
                "Magnesium from dark leafy greens, nuts (400mg daily)",
                "Vitamin B2 (Riboflavin) from eggs, almonds",
                "Omega-3 fatty acids from walnuts, flaxseeds",
                "Stay hydrated - 8-10 glasses water daily",
                "Ginger tea - natural pain reliever"
            ],
            activities: [
                "Cold or warm compress on head/neck",
                "Gentle neck and shoulder stretches",
                "Walking in fresh air for 15-20 minutes",
                "Avoid bright lights and loud sounds",
                "Reduce screen time"
            ],
            meditation: [
                "Progressive muscle relaxation",
                "Deep breathing - 4-7-8 technique",
                "Mindfulness meditation - 10 minutes",
                "Guided imagery for pain relief"
            ],
            sleepRoutine: [
                "Regular sleep schedule - same time daily",
                "Dark, quiet room for sleep",
                "Avoid caffeine after 2 PM",
                "Lavender aromatherapy before bed"
            ],
            ayurvedic: [
                "Brahmi oil massage on scalp",
                "Peppermint oil on temples (diluted)",
                "Tulsi tea to relieve tension",
                "Triphala for detoxification",
                "Nasya (nasal drops) with sesame oil"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        // Chronic Medical Conditions
        "Diabetes": HealthRecommendation(
            symptoms: [
                "Increased thirst and frequent urination",
                "Extreme hunger",
                "Unexplained weight loss",
                "Fatigue and weakness",
                "Blurred vision",
                "Slow-healing sores or frequent infections",
                "Tingling in hands or feet"
            ],
            supplements: [
                "Cinnamon - 1 tsp daily (regulates blood sugar)",
                "Fenugreek seeds soaked overnight",
                "Bitter gourd (karela) juice in morning",
                "Amla (Indian gooseberry) - vitamin C rich",
                "Chromium from broccoli, whole grains",
                "Omega-3 from fish, flaxseeds"
            ],
            activities: [
                "Brisk walking - 30 minutes after each meal",
                "Yoga - Dhanurasana (Bow Pose), stimulates pancreas",
                "Yoga - Paschimottanasana (Seated Forward Bend), massages organs",
                "Yoga - Ardha Matsyendrasana (Half Spinal Twist), pancreas health",
                "Swimming - 3 times per week, low impact cardio",
                "Strength training - 2 times per week, improves insulin sensitivity",
                "Cycling - 20-30 minutes, moderate intensity",
                "Monitor blood glucose regularly before/after exercise"
            ],
            meditation: [
                "Kapalabhati Pranayama - stimulates pancreas and metabolism",
                "Agni Sara (Fire Cleansing) - abdominal pumping, aids digestion",
                "Bhastrika Pranayama (Bellows Breath) - energizes, regulates metabolism",
                "Prana Mudra (Life Force) - increases vitality, reduces fatigue",
                "Apana Mudra (Downward Flow) - aids elimination and digestion",
                "Manipura Chakra focus (Solar Plexus) - regulates metabolism and digestion",
                "Mindful eating meditation - slow, conscious eating",
                "Stress reduction - 15 minutes daily (stress raises blood sugar)"
            ],
            sleepRoutine: [
                "Consistent sleep schedule - 7-8 hours",
                "Avoid late night snacking",
                "No sugary foods 3 hours before bed",
                "Monitor blood sugar before sleep"
            ],
            ayurvedic: [
                "Gurmar (Gymnema sylvestre) - sugar destroyer",
                "Jamun (Black plum) seeds powder",
                "Neem leaves - 4-5 leaves on empty stomach",
                "Vijaysar (Pterocarpus marsupium) water",
                "Methi (Fenugreek) water in morning"
            ],
            care: [
                "⚠️ AVOID: White rice, white bread, refined carbs",
                "⚠️ AVOID: Sugary drinks, sodas, fruit juices with added sugar",
                "⚠️ AVOID: Processed foods high in trans fats",
                "⚠️ AVOID: Skipping meals or irregular eating patterns",
                "⚠️ AVOID: Alcohol on empty stomach",
                "⚠️ AVOID: High-stress situations without management plan",
                "⚠️ AVOID: Going barefoot (prevents foot injuries)",
                "🚨 SEEK HELP IF: Blood sugar below 70 mg/dL (hypoglycemia)",
                "🚨 SEEK HELP IF: Blood sugar above 250 mg/dL persistently",
                "🚨 SEEK HELP IF: Ketones in urine (diabetic ketoacidosis)",
                "🚨 SEEK HELP IF: Severe numbness or pain in feet",
                "🚨 SEEK HELP IF: Vision changes or eye problems",
                "🚨 SEEK HELP IF: Persistent nausea, vomiting, or abdominal pain",
                "🚨 SEEK HELP IF: Non-healing wound or ulcer",
                "🚨 SEEK HELP IF: Signs of infection with slow healing"
            ]
        ),
        
        "Hypertension (High Blood Pressure)": HealthRecommendation(
            symptoms: [
                "Often no symptoms (silent killer)",
                "Severe headache",
                "Chest pain",
                "Dizziness",
                "Difficulty breathing",
                "Nosebleeds",
                "Visual changes",
                "Blood in urine (severe cases)"
            ],
            supplements: [
                "Potassium from bananas, sweet potatoes, spinach",
                "Magnesium from nuts, seeds, whole grains",
                "Omega-3 from fatty fish (salmon, sardines)",
                "Beetroot juice - 250ml daily",
                "Garlic - 1-2 cloves raw daily",
                "Reduce sodium intake to <2300mg daily"
            ],
            activities: [
                "Aerobic exercise - 150 minutes per week",
                "Brisk walking - 30-45 minutes daily",
                "Swimming or cycling - 3 times weekly",
                "Yoga (avoid inversions) - daily",
                "Deep breathing exercises - 3 times daily",
                "Monitor BP regularly"
            ],
            meditation: [
                "Meditation - 20 minutes daily to reduce stress",
                "Progressive muscle relaxation",
                "Guided imagery for calmness",
                "Mindfulness practices throughout day"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours consistently",
                "Avoid caffeine after 2 PM",
                "Reduce screen time before bed",
                "Practice relaxation before sleep",
                "Elevate head slightly if needed"
            ],
            ayurvedic: [
                "Arjuna bark powder - heart health",
                "Ashwagandha - stress reduction",
                "Tulsi tea - calming effect",
                "Brahmi - reduces anxiety",
                "Triphala for detoxification",
                "Punarnava - diuretic properties"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Asthma": HealthRecommendation(
            symptoms: [
                "Shortness of breath",
                "Chest tightness or pain",
                "Wheezing when exhaling",
                "Coughing or wheezing attacks",
                "Difficulty sleeping due to breathing",
                "Fatigue during physical activity"
            ],
            supplements: [
                "Vitamin D - 2000-4000 IU daily",
                "Magnesium from pumpkin seeds, dark chocolate",
                "Omega-3 fatty acids - anti-inflammatory",
                "Ginger tea - 2-3 times daily",
                "Turmeric with black pepper",
                "Avoid dairy and processed foods"
            ],
            activities: [
                "Breathing exercises (Pranayama) - 15 minutes daily",
                "Swimming - excellent for lung capacity",
                "Yoga - gentle poses, avoid strain",
                "Walking in clean air areas",
                "Avoid cold, dry air and pollution",
                "Keep rescue inhaler always accessible"
            ],
            meditation: [
                "Pranayama - Anulom Vilom (alternate nostril)",
                "Deep diaphragmatic breathing",
                "Mindfulness to reduce anxiety",
                "Relaxation techniques for attacks"
            ],
            sleepRoutine: [
                "Sleep 8 hours with head elevated",
                "Use air purifier in bedroom",
                "Dust-free sleeping environment",
                "Avoid allergens (dust mites, pet dander)",
                "Keep bedroom humidity at 30-50%"
            ],
            ayurvedic: [
                "Vasaka (Adhatoda vasica) - bronchodilator",
                "Turmeric milk before bed",
                "Ginger and honey mixture",
                "Tulsi tea - respiratory support",
                "Licorice root tea (short-term only)",
                "Haridra (Turmeric) with warm milk"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Arthritis": HealthRecommendation(
            symptoms: [
                "Joint pain and stiffness",
                "Swelling around joints",
                "Redness and warmth in joints",
                "Decreased range of motion",
                "Morning stiffness",
                "Difficulty with daily activities"
            ],
            supplements: [
                "Omega-3 fatty acids - 1000mg twice daily",
                "Turmeric (Curcumin) - 500mg daily",
                "Ginger - fresh or tea daily",
                "Vitamin D - 2000 IU daily",
                "Calcium from dairy, leafy greens",
                "Avoid nightshade vegetables if sensitive"
            ],
            activities: [
                "Low-impact exercises - swimming, cycling",
                "Gentle yoga - 20-30 minutes daily",
                "Range of motion exercises",
                "Tai Chi - joint mobility",
                "Warm-up before any activity",
                "Avoid high-impact activities"
            ],
            meditation: [
                "Mindfulness meditation for pain management",
                "Guided imagery for joint healing",
                "Deep breathing to reduce inflammation",
                "Body scan meditation"
            ],
            sleepRoutine: [
                "Sleep 8 hours on supportive mattress",
                "Use pillows to support joints",
                "Warm bath with Epsom salt before bed",
                "Keep joints warm during sleep",
                "Gentle stretching before bed"
            ],
            ayurvedic: [
                "Ashwagandha - anti-inflammatory",
                "Guggul (Commiphora mukul) - joint health",
                "Shallaki (Boswellia) - reduces inflammation",
                "Ginger and turmeric paste on joints",
                "Nirgundi oil massage on affected areas",
                "Triphala for detoxification"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        // Dermatological & Integumentary Issues
        "Acne": HealthRecommendation(
            symptoms: [
                "Pimples, blackheads, or whiteheads",
                "Red, inflamed skin",
                "Oily skin",
                "Scarring or dark spots",
                "Painful cysts (severe cases)",
                "Uneven skin texture"
            ],
            supplements: [
                "Zinc from pumpkin seeds - 8-11mg daily",
                "Vitamin A from carrots, sweet potatoes",
                "Omega-3 fatty acids - anti-inflammatory",
                "Probiotics from yogurt, fermented foods",
                "Green tea - 2-3 cups daily",
                "Avoid dairy and high-glycemic foods"
            ],
            activities: [
                "Exercise 30 minutes daily - improves circulation",
                "Shower immediately after sweating",
                "Facial steaming 1-2 times weekly",
                "Gentle facial massage with oil",
                "Stay hydrated - 8-10 glasses water",
                "Avoid touching face frequently"
            ],
            meditation: [
                "Stress reduction meditation",
                "Mindfulness practices",
                "Deep breathing exercises"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours consistently",
                "Change pillowcase every 2-3 days",
                "Remove makeup before bed",
                "Use clean towels on face",
                "Avoid sleeping on stomach (face in pillow)"
            ],
            ayurvedic: [
                "Neem face pack - antibacterial",
                "Turmeric and honey mask weekly",
                "Aloe vera gel - soothing and healing",
                "Multani mitti (Fuller's earth) face pack",
                "Triphala for internal cleansing",
                "Manjistha for blood purification"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Eczema": HealthRecommendation(
            symptoms: [
                "Dry, itchy skin",
                "Red to brownish-gray patches",
                "Small raised bumps (may leak fluid)",
                "Thickened, cracked, scaly skin",
                "Raw, sensitive, swollen skin from scratching"
            ],
            supplements: [
                "Omega-3 fatty acids - 2000mg daily",
                "Vitamin D - 2000-4000 IU daily",
                "Probiotics - gut health is crucial",
                "Vitamin E from nuts, seeds",
                "Stay hydrated - 8-10 glasses water",
                "Avoid trigger foods (dairy, gluten, eggs)"
            ],
            activities: [
                "Gentle exercise - avoid excessive sweating",
                "Swimming in saltwater (not chlorinated)",
                "Yoga for stress management",
                "Avoid hot showers - use lukewarm water",
                "Apply moisturizer immediately after bathing",
                "Wear cotton clothing, avoid synthetics"
            ],
            meditation: [
                "Stress reduction meditation - eczema triggered by stress",
                "Mindfulness practices",
                "Deep breathing exercises",
                "Guided relaxation"
            ],
            sleepRoutine: [
                "Sleep 8 hours in cool room",
                "Use cotton sheets and bedding",
                "Apply thick moisturizer before bed",
                "Keep nails short to avoid scratching",
                "Use humidifier in bedroom"
            ],
            ayurvedic: [
                "Neem oil application - antibacterial",
                "Coconut oil massage - moisturizing",
                "Turmeric and neem paste (external)",
                "Triphala for detoxification",
                "Manjistha for blood purification",
                "Avoid hot, spicy foods (aggravate Pitta)"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Hair Loss": HealthRecommendation(
            symptoms: [
                "Gradual thinning on top of head",
                "Circular or patchy bald spots",
                "Sudden loosening of hair",
                "Full-body hair loss (medical treatments)",
                "Patches of scaling on scalp (ringworm)"
            ],
            supplements: [
                "Biotin - 2.5-5mg daily",
                "Iron from spinach, lentils, red meat",
                "Zinc from pumpkin seeds, chickpeas",
                "Vitamin D - 2000 IU daily",
                "Protein - 0.8g per kg body weight",
                "Omega-3 from fish, flaxseeds"
            ],
            activities: [
                "Scalp massage - 5-10 minutes daily",
                "Yoga - especially inversions (increases blood flow)",
                "Regular exercise - 30 minutes daily",
                "Reduce stress through activities",
                "Avoid tight hairstyles",
                "Protect hair from sun and pollution"
            ],
            meditation: [
                "Stress reduction meditation - stress causes hair loss",
                "Deep breathing exercises",
                "Mindfulness practices",
                "Yoga nidra for relaxation"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours consistently",
                "Use silk or satin pillowcase",
                "Tie hair loosely if needed",
                "Scalp massage before bed",
                "Avoid sleeping with wet hair"
            ],
            ayurvedic: [
                "Bhringraj oil - king of herbs for hair",
                "Amla oil massage - strengthens roots",
                "Brahmi oil - nourishes scalp",
                "Fenugreek seed paste - promotes growth",
                "Curry leaves with coconut oil",
                "Onion juice on scalp (rinse after 30 min)"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        // Hormonal & Systemic Vitality
        "Stress & Anxiety": HealthRecommendation(
            symptoms: [
                "Excessive worry or fear",
                "Restlessness or feeling on edge",
                "Rapid heartbeat",
                "Sweating and trembling",
                "Difficulty concentrating",
                "Sleep problems",
                "Muscle tension",
                "Fatigue"
            ],
            supplements: [
                "Magnesium from dark leafy greens, nuts - 400mg daily",
                "Omega-3 fatty acids - brain health",
                "B-complex vitamins from whole grains",
                "Vitamin D - 2000 IU daily",
                "Chamomile or passionflower tea",
                "L-theanine from green tea"
            ],
            activities: [
                "Aerobic exercise - 30 minutes daily, reduces cortisol",
                "Yoga - Balasana (Child's Pose), grounding and calming",
                "Yoga - Viparita Karani (Legs Up Wall), deep relaxation",
                "Yoga - Savasana (Corpse Pose), total body relaxation",
                "Yoga - Supta Baddha Konasana (Reclining Bound Angle), opens heart",
                "Swimming - rhythmic, meditative movement",
                "Tai Chi - slow, mindful movement",
                "Nature walks - forest bathing, 20-30 minutes",
                "Progressive muscle relaxation - tense and release",
                "Gentle Swedish massage - relaxation",
                "Limit caffeine after 2 PM and avoid alcohol"
            ],
            meditation: [
                "Nadi Shodhana (Alternate Nostril) - balances nervous system",
                "Bhramari Pranayama (Bee Breath) - instantly calms mind",
                "Ujjayi Breath (Ocean Breath) - activates parasympathetic response",
                "4-7-8 Breathing - inhale 4, hold 7, exhale 8 counts",
                "Sitali Pranayama (Cooling Breath) - cools anger and anxiety",
                "Gyan Mudra (Wisdom) - calms mind, enhances focus",
                "Dhyana Mudra (Meditation) - deep meditation posture",
                "Anjali Mudra (Prayer) - centers energy, calms heart",
                "Muladhara Chakra (Root) - grounding, safety, security",
                "Anahata Chakra (Heart) - love, compassion, emotional balance",
                "Mindfulness meditation - 20 minutes, twice daily",
                "Body scan meditation - releases tension",
                "Loving-kindness (Metta) meditation - cultivates compassion",
                "Yoga nidra - deep relaxation, reduces stress hormones"
            ],
            sleepRoutine: [
                "Consistent sleep schedule - 7-8 hours",
                "Bedtime routine - relaxing activities",
                "No screens 1 hour before bed",
                "Chamomile tea before sleep",
                "Cool, dark room",
                "Journaling to release thoughts"
            ],
            ayurvedic: [
                "Ashwagandha - adaptogen for stress",
                "Brahmi - calms nervous system",
                "Jatamansi - promotes relaxation",
                "Tulsi tea - reduces cortisol",
                "Shankhpushpi - mental clarity",
                "Abhyanga (oil massage) with sesame oil"
            ],
            care: [
                "⚠️ AVOID: Excessive caffeine (over 200mg/day)",
                "⚠️ AVOID: Alcohol as coping mechanism",
                "⚠️ AVOID: Skipping meals or irregular eating",
                "⚠️ AVOID: Overcommitting and saying yes to everything",
                "⚠️ AVOID: Constant news and social media scrolling",
                "⚠️ AVOID: Isolating yourself from support system",
                "⚠️ AVOID: Neglecting self-care and rest",
                "🚨 SEEK HELP IF: Panic attacks interfere with daily life",
                "🚨 SEEK HELP IF: Anxiety persists despite self-care efforts",
                "🚨 SEEK HELP IF: Thoughts of self-harm or suicide",
                "🚨 SEEK HELP IF: Unable to work or function normally",
                "🚨 SEEK HELP IF: Physical symptoms worsen (chest pain, severe headaches)",
                "🚨 SEEK HELP IF: Substance use increases to cope",
                "🚨 SEEK HELP IF: Relationships severely affected"
            ]
        ),
        
        "Low Energy & Fatigue": HealthRecommendation(
            symptoms: [
                "Persistent tiredness despite rest",
                "Lack of motivation",
                "Difficulty concentrating",
                "Weakness",
                "Mood changes",
                "Need for excessive sleep",
                "Reduced physical performance"
            ],
            supplements: [
                "Iron from spinach, lentils, red meat - if deficient",
                "Vitamin B12 from eggs, fish, dairy",
                "Magnesium from nuts, seeds, dark chocolate",
                "Coenzyme Q10 - energy production",
                "Vitamin D - 2000-4000 IU daily",
                "Avoid refined sugars and processed foods"
            ],
            activities: [
                "Morning sunlight exposure - 15-20 minutes",
                "Moderate exercise - avoid overexertion",
                "Yoga - energizing poses (sun salutations)",
                "Short walks after meals",
                "Gradually increase activity levels",
                "Avoid prolonged sitting"
            ],
            meditation: [
                "Energizing breathwork - Kapalabhati",
                "Morning meditation for alertness",
                "Visualization of energy flow",
                "Mindfulness to identify energy drains"
            ],
            sleepRoutine: [
                "Sleep 7-9 hours consistently",
                "Wake at same time daily",
                "Avoid daytime naps over 20 minutes",
                "Create restful sleep environment",
                "No caffeine after 2 PM"
            ],
            ayurvedic: [
                "Ashwagandha - increases vitality",
                "Shatavari - rejuvenating tonic",
                "Chyawanprash - energy booster",
                "Ginseng tea - stimulating",
                "Triphala for detoxification",
                "Abhyanga (oil massage) for rejuvenation"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Depression": HealthRecommendation(
            symptoms: [
                "Persistent sad, anxious, or empty mood",
                "Loss of interest in activities",
                "Fatigue and decreased energy",
                "Difficulty concentrating",
                "Changes in appetite or weight",
                "Sleep disturbances",
                "Feelings of worthlessness",
                "Thoughts of death or suicide"
            ],
            supplements: [
                "Omega-3 fatty acids - 1000-2000mg daily (brain health)",
                "Vitamin D - 2000-4000 IU daily",
                "B-complex vitamins from whole grains, eggs",
                "Folate from leafy greens, legumes",
                "Magnesium from nuts, seeds",
                "St. John's Wort tea (consult doctor first)"
            ],
            activities: [
                "Aerobic exercise - 30-45 minutes, 5 days/week",
                "Morning sunlight exposure - crucial",
                "Social activities - connect with others",
                "Nature walks - proven mood booster",
                "Yoga - especially heart-opening poses",
                "Volunteering - gives sense of purpose"
            ],
            meditation: [
                "Loving-kindness meditation",
                "Mindfulness meditation - 20 minutes daily",
                "Gratitude practice - daily journaling",
                "Guided imagery for positive thoughts",
                "Breathwork to lift mood"
            ],
            sleepRoutine: [
                "Regular sleep schedule - crucial for mood",
                "Wake at same time daily - even weekends",
                "Morning light exposure immediately",
                "Avoid afternoon naps",
                "Bedtime routine for consistency"
            ],
            ayurvedic: [
                "Ashwagandha - mood stabilizer",
                "Brahmi - mental clarity and calmness",
                "Shankhpushpi - reduces depression",
                "Jatamansi - calms mind",
                "Saffron - natural antidepressant",
                "Abhyanga (oil massage) - releases tension"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Weight Gain": HealthRecommendation(
            symptoms: [
                "Difficulty gaining weight despite eating",
                "Below normal BMI",
                "Weak muscles",
                "Low energy levels",
                "Poor appetite",
                "Difficulty recovering from illness"
            ],
            supplements: [
                "Protein-rich foods - eggs, fish, legumes, nuts",
                "Healthy fats - avocados, olive oil, nuts",
                "Complex carbs - sweet potatoes, oats, quinoa",
                "Banana smoothies with peanut butter",
                "Dates and dried fruits - calorie dense",
                "Homemade protein shakes"
            ],
            activities: [
                "Strength training - 3-4 times per week",
                "Compound exercises - squats, deadlifts",
                "Reduce cardio - minimal aerobic exercise",
                "Progressive overload in workouts",
                "Adequate rest between workouts",
                "Focus on muscle building"
            ],
            meditation: [
                "Stress reduction - stress can prevent weight gain",
                "Mindful eating practices",
                "Visualization of health goals",
                "Relaxation to improve digestion"
            ],
            sleepRoutine: [
                "Sleep 8-9 hours - crucial for muscle recovery",
                "Consistent sleep schedule",
                "Protein-rich snack before bed",
                "Avoid stimulants before sleep"
            ],
            ayurvedic: [
                "Ashwagandha - increases muscle mass",
                "Shatavari - nourishing tonic",
                "Vidarikanda - weight gain herb",
                "Banana with milk and honey",
                "Ghee in meals - healthy fats",
                "Chyawanprash - nutritive tonic"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Weight Loss Issues": HealthRecommendation(
            symptoms: [
                "Excess body weight",
                "Difficulty losing weight",
                "Lack of energy for exercise",
                "Emotional eating patterns",
                "Slow metabolism",
                "Difficulty with portion control"
            ],
            supplements: [
                "High fiber foods - vegetables, fruits, whole grains",
                "Lean protein - chicken, fish, tofu, legumes",
                "Green tea - boosts metabolism",
                "Apple cider vinegar - 1 tbsp before meals",
                "Drink water before meals - increases satiety",
                "Avoid processed foods and added sugars"
            ],
            activities: [
                "Cardio - 150 minutes per week minimum",
                "HIIT workouts - 20-30 minutes, 3 times/week",
                "Strength training - maintains muscle mass",
                "Walking 10,000 steps daily",
                "Active lifestyle - take stairs, park farther",
                "Track calories and portion sizes"
            ],
            meditation: [
                "Mindful eating - chew slowly, savor food",
                "Stress reduction - stress causes weight gain",
                "Visualization of weight loss goals",
                "Emotional eating awareness"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours - lack of sleep causes weight gain",
                "Consistent sleep schedule",
                "No late-night eating",
                "Avoid screens before bed"
            ],
            ayurvedic: [
                "Triphala - aids digestion and weight loss",
                "Guggul - fat metabolism",
                "Ginger and lemon tea - morning drink",
                "Cinnamon - regulates blood sugar",
                "Methi (Fenugreek) water - on empty stomach",
                "Vrikshamla (Garcinia cambogia)"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        // Localized Ailments
        "Back Pain": HealthRecommendation(
            symptoms: [
                "Dull, aching sensation in back",
                "Sharp, shooting pain",
                "Pain that radiates down leg (sciatica)",
                "Stiffness and limited mobility",
                "Muscle spasms",
                "Pain that worsens with bending/lifting"
            ],
            supplements: [
                "Magnesium from nuts, dark chocolate - muscle relaxation",
                "Calcium from dairy, leafy greens - bone health",
                "Vitamin D - 2000 IU daily",
                "Omega-3 fatty acids - reduce inflammation",
                "Turmeric with black pepper - natural anti-inflammatory",
                "Stay hydrated for disc health"
            ],
            activities: [
                "Core strengthening - planks, bridges, bird-dog",
                "Yoga - Marjaryasana-Bitilasana (Cat-Cow), mobilizes spine",
                "Yoga - Balasana (Child's Pose), stretches lower back",
                "Yoga - Bhujangasana (Cobra Pose), strengthens back muscles",
                "Yoga - Setu Bandhasana (Bridge Pose), strengthens core",
                "Yoga - Supta Matsyendrasana (Supine Spinal Twist), releases tension",
                "Swimming - backstroke and freestyle, low impact",
                "Walking - 30 minutes daily, maintains mobility",
                "Pilates - core strengthening",
                "Hot compress - 15-20 minutes for muscle spasms",
                "Cold pack - first 48 hours after injury",
                "Contrast therapy - alternate hot/cold for chronic pain",
                "Deep tissue massage - for chronic tightness",
                "Avoid prolonged sitting - stand/stretch every 30 minutes",
                "Proper lifting technique - bend knees, keep back straight"
            ],
            meditation: [
                "Anulom Vilom (Alternate Nostril) - reduces muscle tension",
                "Ujjayi Pranayama - relaxes tight muscles",
                "Vayu Mudra (Air) - relieves gas-related back pain",
                "Apana Mudra - aids elimination, reduces lower back strain",
                "Muladhara Chakra (Root) - stability, supports lower back",
                "Swadhisthana Chakra (Sacral) - lower back and hip health",
                "Body scan meditation - release tension systematically",
                "Guided imagery - visualize pain dissolving",
                "Mindfulness meditation - accept pain without resistance"
            ],
            sleepRoutine: [
                "Sleep on supportive medium-firm mattress",
                "Side sleeping with pillow between knees",
                "Back sleeping with pillow under knees",
                "Avoid stomach sleeping (strains neck and back)",
                "Gentle stretches before bed",
                "Hot/cold therapy before sleep"
            ],
            ayurvedic: [
                "Mahanarayana oil massage - pain relief",
                "Nirgundi oil application",
                "Ashwagandha - anti-inflammatory",
                "Guggul - joint and muscle health",
                "Shallaki (Boswellia) - reduces pain",
                "Warm sesame oil massage"
            ],
            care: [
                "⚠️ AVOID: Prolonged sitting (over 30 minutes without break)",
                "⚠️ AVOID: Heavy lifting without proper technique",
                "⚠️ AVOID: Twisting motions while carrying weight",
                "⚠️ AVOID: High-impact activities (running, jumping) during acute phase",
                "⚠️ AVOID: Soft, unsupportive mattresses",
                "⚠️ AVOID: Wearing high heels regularly",
                "⚠️ AVOID: Carrying heavy backpacks or purses on one shoulder",
                "⚠️ AVOID: Sudden, jerky movements",
                "🚨 SEEK HELP IF: Loss of bowel or bladder control",
                "🚨 SEEK HELP IF: Numbness in groin or inner thighs (saddle anesthesia)",
                "🚨 SEEK HELP IF: Progressive leg weakness",
                "🚨 SEEK HELP IF: Pain after trauma or fall",
                "🚨 SEEK HELP IF: Pain accompanied by unexplained weight loss",
                "🚨 SEEK HELP IF: Fever with back pain",
                "🚨 SEEK HELP IF: Severe pain not improved after 6 weeks",
                "🚨 SEEK HELP IF: Pain worsens at night or when lying down"
            ]
        ),
        
        "Joint Pain": HealthRecommendation(
            symptoms: [
                "Pain, aching, or soreness in joints",
                "Swelling and inflammation",
                "Stiffness (especially in morning)",
                "Reduced range of motion",
                "Weakness in affected joints",
                "Cracking or popping sounds"
            ],
            supplements: [
                "Omega-3 fatty acids - 1000mg twice daily",
                "Turmeric (Curcumin) - 500mg daily with black pepper",
                "Ginger - fresh or tea",
                "Vitamin D - 2000 IU daily",
                "Calcium from dairy, fortified foods",
                "Collagen from bone broth"
            ],
            activities: [
                "Low-impact exercises - swimming, cycling",
                "Gentle yoga - joint mobility",
                "Tai Chi - improves balance and flexibility",
                "Range of motion exercises daily",
                "Avoid high-impact activities",
                "Maintain healthy weight - reduces joint stress"
            ],
            meditation: [
                "Pain management meditation",
                "Deep breathing for inflammation",
                "Guided imagery for healing",
                "Body awareness practices"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours on supportive surface",
                "Use pillows to support joints",
                "Warm compress before bed",
                "Keep joints warm during sleep",
                "Gentle stretching before bed"
            ],
            ayurvedic: [
                "Nirgundi oil for joint pain",
                "Shallaki (Boswellia) - anti-inflammatory",
                "Guggul - joint health",
                "Ashwagandha for inflammation",
                "Ginger and turmeric paste (external)",
                "Castor oil massage with heat"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Eye Strain": HealthRecommendation(
            symptoms: [
                "Sore, tired, burning, or itching eyes",
                "Watery or dry eyes",
                "Blurred or double vision",
                "Headache",
                "Sore neck, shoulders, or back",
                "Increased sensitivity to light",
                "Difficulty concentrating"
            ],
            supplements: [
                "Vitamin A from carrots, sweet potatoes",
                "Omega-3 fatty acids - for dry eyes",
                "Lutein and zeaxanthin from leafy greens",
                "Vitamin C from citrus fruits",
                "Vitamin E from nuts and seeds",
                "Stay hydrated - 8 glasses water daily"
            ],
            activities: [
                "20-20-20 rule: Every 20 min, look 20 feet away for 20 sec",
                "Blink frequently when using screens",
                "Adjust screen brightness and contrast",
                "Position screen 20-26 inches from eyes",
                "Use anti-glare screen protector",
                "Eye exercises - rotations, focusing",
                "Reduce screen time before bed"
            ],
            meditation: [
                "Eye palming - warm palms over closed eyes",
                "Visualization exercises",
                "Relaxation meditation",
                "Mindful breaks from screen"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours for eye recovery",
                "No screens 1 hour before bed",
                "Cool cucumber slices on eyes",
                "Dark, quiet room",
                "Adequate humidity in bedroom"
            ],
            ayurvedic: [
                "Triphala eye wash - cleansing",
                "Rose water eye drops - soothing",
                "Ghee applied around eyes before bed",
                "Amla juice - vitamin C for eyes",
                "Shatavari - nourishes eyes",
                "Netra Tarpana (ghee eye bath) - monthly"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        // Life-Stage Conditions
        "Pregnancy": HealthRecommendation(
            symptoms: [
                "Missed period",
                "Nausea or morning sickness",
                "Tender, swollen breasts",
                "Fatigue",
                "Frequent urination",
                "Mood changes",
                "Food aversions or cravings"
            ],
            supplements: [
                "Prenatal vitamins with folic acid (400-800mcg)",
                "Iron - as prescribed by doctor",
                "Calcium - 1000mg daily from dairy, fortified foods",
                "DHA omega-3 - brain development",
                "Vitamin D - 600 IU daily",
                "Plenty of water - stay hydrated"
            ],
            activities: [
                "Prenatal yoga - safe poses only",
                "Walking - 30 minutes daily",
                "Swimming - excellent low-impact exercise",
                "Pelvic floor exercises (Kegels)",
                "Avoid contact sports and risky activities",
                "Consult doctor before starting any exercise"
            ],
            meditation: [
                "Prenatal meditation - bonding with baby",
                "Deep breathing for labor preparation",
                "Visualization of healthy pregnancy",
                "Mindfulness to reduce anxiety",
                "Guided relaxation exercises"
            ],
            sleepRoutine: [
                "Sleep on left side - improves blood flow",
                "Use pregnancy pillow for support",
                "Sleep 8-9 hours plus naps as needed",
                "Avoid lying flat on back after 20 weeks",
                "Elevate legs to reduce swelling"
            ],
            ayurvedic: [
                "Ghee with warm milk before bed",
                "Dates - especially in third trimester",
                "Shatavari - supports pregnancy (consult doctor)",
                "Coconut water - hydrating and cooling",
                "Gentle abhyanga with pregnancy-safe oils",
                "Avoid strong herbs - consult Ayurvedic practitioner"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Menopausal Symptoms": HealthRecommendation(
            symptoms: [
                "Hot flashes and night sweats",
                "Irregular periods",
                "Mood changes and irritability",
                "Sleep problems",
                "Vaginal dryness",
                "Weight gain and slowed metabolism",
                "Thinning hair and dry skin"
            ],
            supplements: [
                "Calcium - 1200mg daily for bone health",
                "Vitamin D - 2000 IU daily",
                "Vitamin E - for hot flashes",
                "Magnesium - 400mg daily",
                "Omega-3 fatty acids - mood and joint health",
                "Flaxseeds - phytoestrogens, 1-2 tbsp daily"
            ],
            activities: [
                "Weight-bearing exercises - prevent osteoporosis",
                "Yoga - reduces symptoms and stress",
                "Strength training - 3 times per week",
                "Aerobic exercise - 150 minutes weekly",
                "Pelvic floor exercises",
                "Stay active to manage weight"
            ],
            meditation: [
                "Mindfulness meditation for mood swings",
                "Deep breathing during hot flashes",
                "Guided relaxation for sleep issues",
                "Stress reduction practices",
                "Body awareness meditation"
            ],
            sleepRoutine: [
                "Keep bedroom cool - helps with hot flashes",
                "Layer bedding for easy temperature adjustment",
                "Avoid caffeine and alcohol before bed",
                "Regular sleep schedule",
                "Cotton pajamas and bedding"
            ],
            ayurvedic: [
                "Shatavari - hormonal balance",
                "Ashwagandha - reduces stress and mood swings",
                "Brahmi - mental clarity",
                "Aloe vera juice - cooling effect",
                "Licorice root - phytoestrogenic properties",
                "Abhyanga (oil massage) with cooling oils"
            ],
        care: [
            "⚠️ AVOID: Foods and activities that worsen symptoms",
            "⚠️ AVOID: Ignoring persistent or worsening symptoms",
            "🚨 SEEK HELP IF: Symptoms persist or worsen significantly",
            "🚨 SEEK HELP IF: New concerning symptoms develop"
        ]
        ),
        
        "Bone Health (Osteoporosis)": HealthRecommendation(
            symptoms: [
                "Often no symptoms in early stages",
                "Back pain from fractured vertebrae",
                "Loss of height over time",
                "Stooped posture",
                "Bone fractures that occur easily",
                "Decreased grip strength"
            ],
            supplements: [
                "Calcium - 1000-1200mg daily from dairy, leafy greens",
                "Vitamin D - 2000 IU daily for calcium absorption",
                "Vitamin K2 from fermented foods, leafy greens",
                "Magnesium - 400mg daily",
                "Protein - adequate intake for bone matrix",
                "Avoid excessive caffeine and salt"
            ],
            activities: [
                "Weight-bearing exercises - walking, dancing, hiking",
                "Strength training - 3 times per week",
                "Balance exercises - prevent falls",
                "Yoga - gentle poses, avoid extreme flexion",
                "Tai Chi - improves balance",
                "Avoid smoking and excessive alcohol"
            ],
            meditation: [
                "Mindfulness for overall wellness",
                "Stress reduction - stress affects bone health",
                "Visualization of strong, healthy bones",
                "Body awareness practices"
            ],
            sleepRoutine: [
                "Sleep 7-8 hours for bone regeneration",
                "Supportive mattress",
                "Fall prevention - clear pathways, night lights",
                "Adequate vitamin D exposure during day"
            ],
            ayurvedic: [
                "Ashwagandha - strengthens bones",
                "Shatavari - bone health",
                "Arjuna - calcium and minerals",
                "Guggul - bone metabolism",
                "Sesame seeds and jaggery - calcium rich",
                "Abhyanga (oil massage) with sesame oil"
            ],
            care: [
                "⚠️ AVOID: Excessive caffeine and alcohol",
                "⚠️ AVOID: Smoking (significantly reduces bone density)",
                "⚠️ AVOID: Sedentary lifestyle",
                "⚠️ AVOID: Very low-calorie diets",
                "⚠️ AVOID: Falls - remove tripping hazards at home",
                "🚨 SEEK HELP IF: Sudden severe back pain",
                "🚨 SEEK HELP IF: Fracture from minor fall or injury",
                "🚨 SEEK HELP IF: Loss of height or stooped posture worsens",
                "🚨 SEEK HELP IF: Persistent bone pain"
            ]
        )
    ]

    // MARK: - Medical Sources & Citations

    let referenceSources: [Citation] = [
        Citation(title: "World Health Organization (WHO)", url: "https://www.who.int/health-topics"),
        Citation(title: "MedlinePlus – U.S. National Library of Medicine", url: "https://medlineplus.gov/"),
        Citation(title: "Mayo Clinic – Health Information", url: "https://www.mayoclinic.org/diseases-conditions"),
        Citation(title: "National Institutes of Health (NIH)", url: "https://www.nih.gov/health-information"),
        Citation(title: "Cleveland Clinic – Health Library", url: "https://my.clevelandclinic.org/health"),
        Citation(title: "Centers for Disease Control and Prevention (CDC)", url: "https://www.cdc.gov/health-topics.html"),
        Citation(title: "NIH – National Center for Complementary and Integrative Health (NCCIH)", url: "https://www.nccih.nih.gov/health"),
        Citation(title: "Harvard Health Publishing", url: "https://www.health.harvard.edu/"),
        Citation(title: "NIH – Office of Dietary Supplements", url: "https://ods.od.nih.gov/factsheets/list-all/"),
        Citation(title: "WebMD – Health & Wellness", url: "https://www.webmd.com/")
    ]

}

