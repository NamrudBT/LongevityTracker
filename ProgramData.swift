import Foundation

let programJSON = """
{
  "masterOverview": {
    "objective": "12-month protocol for 50+ male with levo scoliosis, chronic gout, HBP, and history of alcohol/smoking. Goal: Reverse chronic risk, build muscularity, increase mobility, establish permanent behavioral change.",
    "mesocycles": [
      {"name": "I: Foundation", "weeks": "1-12", "goal": "Stabilization, Mobility, Habit", "frequency": "3 Full Body + 5 Cardio", "reps": "12-15", "rpe": "4-6", "rest": "60-90s", "focus": "Form mastery, behavioral fortress"},
      {"name": "II: Strength Endurance", "weeks": "13-24", "goal": "Core Strength, Movement Patterns", "frequency": "4 Upper/Lower + 2 Cardio", "reps": "8-12", "rpe": "6-7", "rest": "90-120s", "focus": "Load >60% 1RM, HBP reduction"},
      {"name": "III: Hypertrophy (OSM)", "weeks": "25-32", "goal": "Maximize Muscle Mass", "frequency": "3 Full Body (H/L/M)", "reps": "6-20 (varied)", "rpe": "7-8", "rest": "60-90s", "focus": "Progressive overload, mechanical tension"},
      {"name": "IV: Integration", "weeks": "33-52", "goal": "Sustained Performance, Mobility", "frequency": "4 Undulating + 2 Mobility", "reps": "6-15 (varied)", "rpe": "5-8", "rest": "Varied", "focus": "Long-term habit, flexibility, longevity"}
    ],
    "safetyRules": [
      "SCOLIOSIS: NEVER use Barbell Back Squat, Conventional Deadlift, or Russian Twists",
      "SCOLIOSIS: ALWAYS use unilateral exercises (single-arm/leg), avoid axial loading",
      "HBP: NEVER hold breath (Valsalva maneuver) - exhale on exertion, inhale on lowering",
      "HBP: ALWAYS warm up 5-10 min, cool down 5-10 min, monitor BP daily",
      "GOUT: If acute flare-up occurs, STOP ALL EXERCISE immediately until resolved",
      "GOUT: Avoid HIIT >75% max HR, maintain 3-4L water daily, follow low-purine diet"
    ]
  },
  "mesocycle1": {
    "weeks": "1-12",
    "days": [
      {"day": "Day A/B/C (same)", "exercises": [
        {"name": "Rotational Angular Breathing", "sets": "1", "reps": "5 min", "weight": "Bodyweight", "video": "Breathing routine", "cue": "Full exhalation, rib cage position"},
        {"name": "Cat/Cow Pose", "sets": "3", "reps": "10", "weight": "Bodyweight", "video": "Cat/Cow video", "cue": "Even spine movement"},
        {"name": "Abdominal Cylinder", "sets": "3", "reps": "10", "weight": "Bodyweight", "video": "youtube.com/watch?v=9wYUawp_lSg", "cue": "Generate internal pressure"},
        {"name": "Pelvic Tilts (Supine)", "sets": "3", "reps": "12", "weight": "Bodyweight", "video": "Pelvic Tilts", "cue": "Improves proprioception"},
        {"name": "Goblet Squat", "sets": "3", "reps": "15", "weight": "BW or Light DB", "video": "youtube.com/watch?v=rVwJlgO_TWY", "cue": "Chest up, controlled descent"},
        {"name": "Modified Push-Ups", "sets": "3", "reps": "Failure", "weight": "Bodyweight", "video": "Modified Push-ups", "cue": "Core braced, shoulders back"},
        {"name": "Single-Arm DB Row", "sets": "3", "reps": "12/arm", "weight": "Light DB", "video": "youtube.com/watch?v=TYmOeShOIpA", "cue": "Two feet planted, even rows"},
        {"name": "Side Leg Raises", "sets": "3", "reps": "10/side", "weight": "Bodyweight", "video": "Side Leg Raises", "cue": "Slow controlled lift"}
      ]}
    ]
  },
  "mesocycle2": {
    "weeks": "13-24",
    "days": [
      {"day": "Lower 1/3 (same)", "exercises": [
        {"name": "Goblet Squat (Progressive Load)", "sets": "4", "reps": "10", "weight": "Moderate DB", "video": "youtube.com/watch?v=Qsze1uysJH8", "cue": "Drive through hips, control descent"},
        {"name": "Dumbbell Romanian Deadlift", "sets": "3", "reps": "10", "weight": "Moderate DB", "video": "DB RDL form", "cue": "Neutral spine, hamstring stretch"},
        {"name": "Split Squats (DB)", "sets": "3", "reps": "10/leg", "weight": "Moderate DB", "video": "Split Squat form", "cue": "Check balance, knee tracking"},
        {"name": "Glute Bridge (Ball/Band)", "sets": "3", "reps": "12", "weight": "Bodyweight/Band", "video": "Bridge with Ball", "cue": "Posterior chain, no spinal load"}
      ]},
      {"day": "Upper 2/4 (same)", "exercises": [
        {"name": "Dumbbell Chest Press (Flat)", "sets": "4", "reps": "10", "weight": "Moderate DB", "video": "youtube.com/watch?v=pKZMNVbfUzQ", "cue": "Independent arms, strict breathing"},
        {"name": "Single-Arm DB Row", "sets": "3", "reps": "10/arm", "weight": "Moderate DB", "video": "youtube.com/watch?v=Zq7Nyk-VCos", "cue": "No spinal rotation during pull"},
        {"name": "Seated DB Military Press", "sets": "3", "reps": "10", "weight": "Moderate DB", "video": "youtube.com/watch?v=gfUg6qWohTk", "cue": "Controlled press, seated stability"},
        {"name": "Pallof Press (Cable/Band)", "sets": "3", "reps": "12/side", "weight": "Cable/Band", "video": "youtube.com/watch?v=cwL4V7ilbAs", "cue": "Anti-rotation, core stability"}
      ]}
    ]
  },
  "mesocycle3": {
    "weeks": "25-32",
    "days": [
      {"day": "Workout A - Heavy", "exercises": [
        {"category": "Big Lower", "choice": "Goblet Squat/Split Squat/DB RDL", "setsRepsWeek12": "3 x 6-8", "setsRepsWeek34": "4 x 6-8", "notes": "Reverse pyramid: -10% weight +1 rep each set"},
        {"category": "Pressing Upper", "choice": "DB Bench Press (any angle)", "setsRepsWeek12": "3 x 8-10", "setsRepsWeek34": "4 x 8-10", "notes": "Independent arm movement"},
        {"category": "Pulling Upper", "choice": "Single-Arm DB Row/Pulldown", "setsRepsWeek12": "3 x 8-10", "setsRepsWeek34": "4 x 8-10", "notes": "No spinal rotation"},
        {"category": "Shoulder Press", "choice": "Seated DB Press", "setsRepsWeek12": "3 x 6-10", "setsRepsWeek34": "4 x 6-10", "notes": "Controlled press"},
        {"category": "Arm Superset", "choice": "Biceps + Triceps (your choice)", "setsRepsWeek12": "2 x 8-10", "setsRepsWeek34": "2 x 8-10", "notes": "Alternate biceps/triceps"}
      ]},
      {"day": "Workout B - Light", "exercises": [
        {"category": "Big Lower", "choice": "Different from Day A (vary)", "setsRepsWeek12": "3 x 15-20", "setsRepsWeek34": "4 x 15-20", "notes": "Higher reps, lighter weight"},
        {"category": "Pressing Upper", "choice": "Different from Day A", "setsRepsWeek12": "3 x 12-15", "setsRepsWeek34": "4 x 12-15", "notes": "Different angle/variation"},
        {"category": "Pulling Upper", "choice": "Different from Day A", "setsRepsWeek12": "3 x 12-15", "setsRepsWeek34": "4 x 12-15", "notes": "Different variation"},
        {"category": "Push/Pull Superset", "choice": "Chest + Back pairing", "setsRepsWeek12": "2 x 12-15", "setsRepsWeek34": "2 x 12-15", "notes": "Alternate chest/back"},
        {"category": "Arm Superset", "choice": "Biceps + Triceps", "setsRepsWeek12": "2 x 8-12", "setsRepsWeek34": "2 x 8-12", "notes": "Different exercises than Day A"}
      ]},
      {"day": "Workout C - Moderate", "exercises": [
        {"category": "Big Lower", "choice": "Different from A & B", "setsRepsWeek12": "3 x 8-10", "setsRepsWeek34": "4 x 8-10", "notes": "Moderate weight & reps"},
        {"category": "Pressing Upper", "choice": "Different from A & B", "setsRepsWeek12": "3 x 10-12", "setsRepsWeek34": "4 x 10-12", "notes": "Third variation"},
        {"category": "Pulling Upper", "choice": "Different from A & B", "setsRepsWeek12": "3 x 10-12", "setsRepsWeek34": "4 x 10-12", "notes": "Third variation"},
        {"category": "Bodyweight Burnout", "choice": "Push-ups + Pull-ups to FAILURE", "setsRepsWeek12": "1 set each", "setsRepsWeek34": "1 set each", "notes": "Max reps, track progress weekly"},
        {"category": "Arm Superset", "choice": "Biceps + Triceps", "setsRepsWeek12": "2 x 8-12", "setsRepsWeek34": "2 x 8-12", "notes": "Third variation"}
      ]}
    ],
    "progression": [
      "Lower Body (6-8 reps): +10 lbs when you hit 8 reps on Set 1",
      "Upper Body (8-10 reps): +5-10 lbs when you hit 10 reps on Set 1",
      "Light Day (12-20 reps): +10 lbs when you hit top of range on Set 1",
      "Reverse Pyramid: Each set after Set 1 = -10% weight, +1 rep target",
      "Week 5 = Start new 4-week block with ALL NEW exercises (rotate variations)"
    ]
  },
  "mesocycle4": {
    "weeks": "33-52",
    "cycle": [
      {"week": "1", "focus": "STRENGTH", "reps": "6-8", "rpe": "8", "rest": "120s", "volume": "Lower", "char": "Heavy weight, low reps, max recruitment"},
      {"week": "2", "focus": "HYPERTROPHY", "reps": "10-12", "rpe": "7", "rest": "60-90s", "volume": "High", "char": "Moderate weight, muscle building"},
      {"week": "3", "focus": "ENDURANCE", "reps": "12-15", "rpe": "5-6", "rest": "30-60s", "volume": "High", "char": "Circuit style, cardiovascular emphasis"},
      {"week": "4", "focus": "DELOAD/RECOVERY", "reps": "10-12", "rpe": "4", "rest": "90s", "volume": "50%", "char": "Active recovery, mobility focus"}
    ],
    "split": [
      {"day": "Day 1", "focus": "Lower Body (Squat Focus)", "exercises": "Goblet Squat, Split Squats, Glute Bridge, Core", "sets": "3-4 (varies)", "notes": "Safe scoliosis exercises"},
      {"day": "Day 2", "focus": "Upper Body (Push Focus)", "exercises": "DB Chest Press, DB Shoulder Press, Triceps", "sets": "3-4 (varies)", "notes": "Seated presses preferred"},
      {"day": "Day 3", "focus": "Lower Body (Hip Hinge)", "exercises": "DB RDL, Glute Bridge, Lunges, Core", "sets": "3-4 (varies)", "notes": "Posterior chain emphasis"},
      {"day": "Day 4", "focus": "Upper Body (Pull Focus)", "exercises": "Single-Arm Row, Pulldowns, Biceps, Pallof Press", "sets": "3-4 (varies)", "notes": "Anti-rotation core work"},
      {"day": "Day 5-6", "focus": "Mobility & Flexibility", "exercises": "Yoga, Stretching, Balance drills, Light cardio", "sets": "20-30 min", "notes": "Fall prevention, longevity"},
      {"day": "Day 7", "focus": "Complete Rest", "exercises": "Recovery day", "sets": "", "notes": "Essential for adaptation"}
    ],
    "mobility": [
      "Hamstring Stretches (essential for scoliosis management)",
      "Tricep Stretches",
      "Single Leg Balance drills (fall prevention)",
      "Light yoga or mobility routines",
      "Cat/Cow and Pelvic Tilts (continue from Mesocycle I)"
    ]
  },
  "tracking": {
    "keyLifts": [
      "Goblet Squat (DB weight)",
      "Single-Arm DB Row (per arm)",
      "DB Chest Press (per hand)",
      "Seated DB Press (per hand)",
      "DB Romanian Deadlift",
      "Split Squat (per hand)"
    ],
    "healthMetrics": [
      {"metric": "Blood Pressure (Systolic)", "target": "<130"},
      {"metric": "Blood Pressure (Diastolic)", "target": "<80"},
      {"metric": "Resting Heart Rate", "target": "60-70"},
      {"metric": "Body Weight (lbs)", "target": "Varies"},
      {"metric": "Gout Flare-ups (count)", "target": "0"}
    ],
    "adherence": [
      {"metric": "Total Workouts (52 weeks)", "target": 156},
      {"metric": "Mesocycle I (Weeks 1-12)", "target": 36},
      {"metric": "Mesocycle II (Weeks 13-24)", "target": 48},
      {"metric": "Mesocycle III (Weeks 25-32)", "target": 24},
      {"metric": "Mesocycle IV (Weeks 33-52)", "target": 80},
      {"metric": "Smoking Abstinence (weeks)", "target": 52},
      {"metric": "Alcohol Compliance (weeks)", "target": 52}
    ]
  },
  "exerciseDatabase": [
    {"name": "Barbell Back Squat", "status": "AVOID", "group": "Legs", "equipment": "Barbell", "rationale": "Axial loading; uneven weight distribution", "alternative": "Goblet Squat"},
    {"name": "Conventional Deadlift", "status": "AVOID", "group": "Posterior Chain", "equipment": "Barbell", "rationale": "High lumbar compression", "alternative": "DB Romanian Deadlift"},
    {"name": "Russian Twists", "status": "AVOID", "group": "Core", "equipment": "Weight/None", "rationale": "High rotation stress on spine", "alternative": "Pallof Press"},
    {"name": "Barbell Bent Row", "status": "AVOID", "group": "Back", "equipment": "Barbell", "rationale": "Fixed bar path, potential asymmetry", "alternative": "Single-Arm DB Row"},
    {"name": "Standing Barbell Press", "status": "AVOID", "group": "Shoulders", "equipment": "Barbell", "rationale": "Excessive spinal loading standing", "alternative": "Seated DB Press"},
    {"name": "Good Mornings", "status": "AVOID", "group": "Posterior Chain", "equipment": "Barbell", "rationale": "High spinal stress", "alternative": "DB RDL"},
    {"name": "Barbell Bench Press (if asymmetric)", "status": "CAUTION", "group": "Chest", "equipment": "Barbell", "rationale": "Fixed bar path may worsen imbalance", "alternative": "DB Chest Press"},
    {"name": "Goblet Squat", "status": "SAFE", "group": "Legs", "equipment": "Dumbbell", "rationale": "Reduces axial load, upright posture", "alternative": "Split Squat"},
    {"name": "Split Squat / Bulgarian Split Squat", "status": "SAFE", "group": "Legs", "equipment": "Dumbbells", "rationale": "Unilateral, addresses asymmetry", "alternative": "Goblet Squat"},
    {"name": "DB Romanian Deadlift", "status": "SAFE", "group": "Posterior Chain", "equipment": "Dumbbells", "rationale": "Hip hinge, minimal lumbar load", "alternative": "Glute Bridge"},
    {"name": "Glute Bridge (Bodyweight/Band)", "status": "SAFE", "group": "Glutes/Hamstrings", "equipment": "None/Band", "rationale": "Posterior chain, zero spinal load", "alternative": "DB RDL"},
    {"name": "Leg Press (Machine)", "status": "SAFE", "group": "Legs", "equipment": "Machine", "rationale": "Supported back, controlled movement", "alternative": "Goblet Squat"},
    {"name": "Walking Lunges", "status": "SAFE", "group": "Legs", "equipment": "Dumbbells/BW", "rationale": "Unilateral, functional movement", "alternative": "Split Squat"},
    {"name": "Step-Ups", "status": "SAFE", "group": "Legs", "equipment": "Dumbbells/BW", "rationale": "Unilateral, low back stress", "alternative": "Split Squat"},
    {"name": "DB Chest Press (any angle)", "status": "SAFE", "group": "Chest", "equipment": "Dumbbells", "rationale": "Independent arms, accommodates asymmetry", "alternative": "Push-Ups"},
    {"name": "Single-Arm DB Row", "status": "SAFE", "group": "Back", "equipment": "Dumbbell", "rationale": "Unilateral, targets imbalances", "alternative": "Cable Row"},
    {"name": "Seated DB Press", "status": "SAFE", "group": "Shoulders", "equipment": "Dumbbells", "rationale": "Seated reduces spinal load", "alternative": "Machine Press"},
    {"name": "Lat Pulldown (Machine)", "status": "SAFE", "group": "Back", "equipment": "Machine", "rationale": "Controlled vertical pull", "alternative": "Single-Arm Row"},
    {"name": "Cable Rows (Seated)", "status": "SAFE", "group": "Back", "equipment": "Cable", "rationale": "Supported back, horizontal pull", "alternative": "Single-Arm Row"},
    {"name": "DB Flyes", "status": "SAFE", "group": "Chest", "equipment": "Dumbbells", "rationale": "Stretch emphasis, low spinal stress", "alternative": "DB Chest Press"},
    {"name": "Push-Ups (Modified)", "status": "SAFE", "group": "Chest/Triceps", "equipment": "Bodyweight", "rationale": "Bodyweight compound, scalable", "alternative": "DB Chest Press"},
    {"name": "Pallof Press", "status": "SAFE", "group": "Core", "equipment": "Cable/Band", "rationale": "Anti-rotation, protects spine", "alternative": "Side Plank"},
    {"name": "Side Plank", "status": "SAFE", "group": "Core", "equipment": "Bodyweight", "rationale": "Static hold, anti-lateral flexion", "alternative": "Pallof Press"},
    {"name": "Dead Bug", "status": "SAFE", "group": "Core", "equipment": "Bodyweight", "rationale": "Anti-extension, low back friendly", "alternative": "Plank"},
    {"name": "Bird Dog", "status": "SAFE", "group": "Core", "equipment": "Bodyweight", "rationale": "Stability, proprioception", "alternative": "Dead Bug"},
    {"name": "Plank (Standard)", "status": "SAFE", "group": "Core", "equipment": "Bodyweight", "rationale": "Anti-extension hold", "alternative": "Dead Bug"},
    {"name": "Abdominal Cylinder Exercise", "status": "SAFE", "group": "Deep Core", "equipment": "Bodyweight", "rationale": "Foundational spine stability", "alternative": "Create Custom"},
    {"name": "Cat/Cow Pose", "status": "SAFE", "group": "Spine Mobility", "equipment": "Bodyweight", "rationale": "Gentle mobility, posture", "alternative": "Pelvic Tilts"},
    {"name": "Pelvic Tilts", "status": "SAFE", "group": "Core", "equipment": "Bodyweight", "rationale": "Proprioception, mobility", "alternative": "Cat/Cow"},
    {"name": "DB Bicep Curls (any variation)", "status": "SAFE", "group": "Biceps", "equipment": "Dumbbells", "rationale": "Isolated, low spinal load", "alternative": "Cable Curl"},
    {"name": "DB Tricep Extensions", "status": "SAFE", "group": "Triceps", "equipment": "Dumbbells", "rationale": "Isolated, seated preferred", "alternative": "Tricep Pushdown"},
    {"name": "Cable Tricep Pushdown", "status": "SAFE", "group": "Triceps", "equipment": "Cable", "rationale": "Isolated, standing okay", "alternative": "DB Extension"}
  ]
}
""".data(using: .utf8)!

struct Program: Codable {
    let masterOverview: MasterOverview
    let mesocycle1: Mesocycle1
    let mesocycle2: Mesocycle2
    let mesocycle3: Mesocycle3
    let mesocycle4: Mesocycle4
    let tracking: Tracking
    let exerciseDatabase: [ExerciseDB]
}

struct MasterOverview: Codable {
    let objective: String
    let mesocycles: [Mesocycle]
    let safetyRules: [String]
}

struct Mesocycle: Codable {
    let name: String
    let weeks: String
    let goal: String
    let frequency: String
    let reps: String
    let rpe: String
    let rest: String
    let focus: String
}

struct Mesocycle1: Codable {
    let weeks: String
    let days: [Day]
}

struct Mesocycle2: Codable {
    let weeks: String
    let days: [Day]
}

struct Mesocycle3: Codable {
    let weeks: String
    let days: [Day3]
    let progression: [String]
}

struct Day3: Codable {
    let day: String
    let exercises: [Exercise3]
}

struct Exercise3: Codable {
    let category: String
    let choice: String
    let setsRepsWeek12: String
    let setsRepsWeek34: String
    let notes: String
}

struct Mesocycle4: Codable {
    let weeks: String
    let cycle: [Cycle]
    let split: [Split]
    let mobility: [String]
}

struct Cycle: Codable {
    let week: String
    let focus: String
    let reps: String
    let rpe: String
    let rest: String
    let volume: String
    let char: String
}

struct Split: Codable {
    let day: String
    let focus: String
    let exercises: String
    let sets: String
    let notes: String
}

struct Tracking: Codable {
    let keyLifts: [String]
    let healthMetrics: [Metric]
    let adherence: [AdherenceMetric]
}

struct Metric: Codable {
    let metric: String
    let target: String
}

struct AdherenceMetric: Codable {
    let metric: String
    let target: Int
}

struct Day: Codable {
    let day: String
    let exercises: [Exercise]
}

struct Exercise: Codable {
    let name: String
    let sets: String
    let reps: String
    let weight: String
    let video: String
    let cue: String
}

struct ExerciseDB: Codable {
    let name: String
    let status: String
    let group: String
    let equipment: String
    let rationale: String
    let alternative: String?
}

let program = try JSONDecoder().decode(Program.self, from: programJSON)
