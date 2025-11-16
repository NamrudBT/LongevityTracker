import SwiftUI
import Charts

struct LongevityProgressView: View {
    @State private var selectedMetric = 0
    let metrics = ["Strength", "Heart Rate", "Blood Pressure", "Weight"]

    var body: some View {
        NavigationView {
            VStack {
                // Metric Selector
                Picker("Metric", selection: $selectedMetric) {
                    ForEach(0..<metrics.count, id: \.self) { index in
                        Text(metrics[index]).tag(index)
                    }
                }
                .pickerStyle(.segmented)
                .padding()

                ScrollView {
                    VStack(spacing: 20) {
                        // Current Week Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Current Progress")
                                .font(.headline)

                            HStack {
                                VStack(alignment: .leading) {
                                    Text("Week")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text("1")
                                        .font(.title)
                                        .bold()
                                }

                                Spacer()

                                VStack(alignment: .trailing) {
                                    Text("Mesocycle")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text("Foundation")
                                        .font(.subheadline)
                                        .bold()
                                }
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)

                        // Key Lifts Progress
                        if selectedMetric == 0 {
                            StrengthProgressView()
                        } else if selectedMetric == 1 {
                            HeartRateProgressView()
                        } else if selectedMetric == 2 {
                            BloodPressureProgressView()
                        } else {
                            WeightProgressView()
                        }

                        // Adherence Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Adherence")
                                .font(.headline)

                            VStack(spacing: 8) {
                                AdherenceRow(title: "Workouts Completed", current: 0, target: 156)
                                AdherenceRow(title: "Current Mesocycle", current: 0, target: 36)
                                AdherenceRow(title: "Smoking Abstinence", current: 0, target: 52)
                                AdherenceRow(title: "Alcohol Compliance", current: 0, target: 52)
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                    .padding()
                }
            }
            .navigationTitle("Progress")
        }
    }
}

struct StrengthProgressView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Key Lifts")
                .font(.headline)

            ForEach(program.tracking.keyLifts, id: \.self) { lift in
                HStack {
                    Text(lift)
                        .font(.subheadline)
                    Spacer()
                    Text("--")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct HeartRateProgressView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Heart Rate Trends")
                .font(.headline)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Resting HR")
                        .font(.subheadline)
                    Spacer()
                    Text("Target: 60-70 bpm")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Text("No data available")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.vertical, 20)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct BloodPressureProgressView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Blood Pressure Trends")
                .font(.headline)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Systolic")
                        .font(.subheadline)
                    Spacer()
                    Text("Target: <130 mmHg")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                HStack {
                    Text("Diastolic")
                        .font(.subheadline)
                    Spacer()
                    Text("Target: <80 mmHg")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Text("No data available")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.vertical, 20)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct WeightProgressView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Weight Trends")
                .font(.headline)

            Text("No data available")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.vertical, 20)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct AdherenceRow: View {
    let title: String
    let current: Int
    let target: Int

    var progress: Double {
        guard target > 0 else { return 0 }
        return Double(current) / Double(target)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.caption)
                Spacer()
                Text("\(current)/\(target)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(.systemGray5))
                        .frame(height: 8)
                        .cornerRadius(4)

                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: geometry.size.width * progress, height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(height: 8)
        }
    }
}

#Preview {
    LongevityProgressView()
}
