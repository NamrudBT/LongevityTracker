import SwiftUI

struct WorkoutsView: View {
    @State private var selectedMesocycle = 0
    let mesocycles = ["I: Foundation", "II: Strength", "III: Hypertrophy", "IV: Integration"]

    var body: some View {
        NavigationView {
            VStack {
                // Mesocycle Selector
                Picker("Mesocycle", selection: $selectedMesocycle) {
                    ForEach(0..<mesocycles.count, id: \.self) { index in
                        Text(mesocycles[index]).tag(index)
                    }
                }
                .pickerStyle(.segmented)
                .padding()

                // Workout List
                ScrollView {
                    VStack(spacing: 16) {
                        if selectedMesocycle == 0 {
                            Mesocycle1WorkoutsView()
                        } else if selectedMesocycle == 1 {
                            Mesocycle2WorkoutsView()
                        } else if selectedMesocycle == 2 {
                            Mesocycle3WorkoutsView()
                        } else {
                            Mesocycle4WorkoutsView()
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Workouts")
        }
    }
}

struct Mesocycle1WorkoutsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Foundation Phase (Weeks 1-12)")
                .font(.headline)

            Text("3 Full Body Workouts + 5 Cardio Sessions")
                .font(.subheadline)
                .foregroundColor(.secondary)

            ForEach(program.mesocycle1.days, id: \.day) { day in
                WorkoutDayCard(day: day.day, exercises: day.exercises)
            }
        }
    }
}

struct Mesocycle2WorkoutsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Strength Endurance (Weeks 13-24)")
                .font(.headline)

            Text("4 Upper/Lower Splits + 2 Cardio Sessions")
                .font(.subheadline)
                .foregroundColor(.secondary)

            ForEach(program.mesocycle2.days, id: \.day) { day in
                WorkoutDayCard(day: day.day, exercises: day.exercises)
            }
        }
    }
}

struct Mesocycle3WorkoutsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Hypertrophy/OSM (Weeks 25-32)")
                .font(.headline)

            Text("3 Full Body (Heavy/Light/Moderate)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            ForEach(program.mesocycle3.days, id: \.day) { day in
                Mesocycle3DayCard(day: day)
            }
        }
    }
}

struct Mesocycle4WorkoutsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Integration (Weeks 33-52)")
                .font(.headline)

            Text("4 Undulating Workouts + 2 Mobility Sessions")
                .font(.subheadline)
                .foregroundColor(.secondary)

            ForEach(program.mesocycle4.split, id: \.day) { split in
                Mesocycle4SplitCard(split: split)
            }
        }
    }
}

struct WorkoutDayCard: View {
    let day: String
    let exercises: [Exercise]
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button(action: { isExpanded.toggle() }) {
                HStack {
                    Text(day)
                        .font(.subheadline)
                        .bold()
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                }
            }
            .foregroundColor(.primary)

            if isExpanded {
                ForEach(exercises, id: \.name) { exercise in
                    ExerciseRow(exercise: exercise)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ExerciseRow: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(exercise.name)
                .font(.subheadline)
                .bold()

            HStack {
                Text("\(exercise.sets) sets × \(exercise.reps) reps")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Text(exercise.weight)
                    .font(.caption)
                    .foregroundColor(.blue)
            }

            Text(exercise.cue)
                .font(.caption)
                .foregroundColor(.orange)
                .italic()
        }
        .padding(.vertical, 4)
    }
}

struct Mesocycle3DayCard: View {
    let day: Day3
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button(action: { isExpanded.toggle() }) {
                HStack {
                    Text(day.day)
                        .font(.subheadline)
                        .bold()
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                }
            }
            .foregroundColor(.primary)

            if isExpanded {
                ForEach(day.exercises, id: \.category) { exercise in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(exercise.category)
                            .font(.caption)
                            .bold()
                        Text(exercise.choice)
                            .font(.caption)
                        Text("Weeks 1-2: \(exercise.setsRepsWeek12)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        Text("Weeks 3-4: \(exercise.setsRepsWeek34)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct Mesocycle4SplitCard: View {
    let split: Split
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button(action: { isExpanded.toggle() }) {
                HStack {
                    Text(split.day)
                        .font(.subheadline)
                        .bold()
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                }
            }
            .foregroundColor(.primary)

            if isExpanded {
                Text(split.focus)
                    .font(.caption)
                    .bold()
                Text(split.exercises)
                    .font(.caption)
                Text(split.notes)
                    .font(.caption)
                    .foregroundColor(.orange)
                    .italic()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    WorkoutsView()
}
