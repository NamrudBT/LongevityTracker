import SwiftUI
import HealthKit

struct HomeView: View {
    @StateObject private var healthManager = HealthManager()
    @StateObject private var bleManager = BLEManager()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Health Metrics Card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Health Metrics")
                            .font(.headline)

                        HStack {
                            MetricView(
                                title: "Heart Rate",
                                value: String(format: "%.0f", healthManager.heartRate),
                                unit: "bpm",
                                icon: "heart.fill",
                                color: .red
                            )

                            MetricView(
                                title: "Blood Pressure",
                                value: "\(Int(healthManager.bloodPressureSys))/\(Int(healthManager.bloodPressureDia))",
                                unit: "mmHg",
                                icon: "waveform.path.ecg",
                                color: .blue
                            )
                        }

                        HStack {
                            MetricView(
                                title: "Resting HR",
                                value: String(format: "%.0f", healthManager.restingHeartRate),
                                unit: "bpm",
                                icon: "heart.circle",
                                color: .orange
                            )

                            MetricView(
                                title: "Weight",
                                value: String(format: "%.1f", healthManager.bodyWeight),
                                unit: "lbs",
                                icon: "scalemass",
                                color: .green
                            )
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    // BLE Heart Rate
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Whoop Heart Rate")
                            .font(.headline)

                        HStack {
                            Image(systemName: "bluetooth")
                                .foregroundColor(.blue)
                            Text("\(Int(bleManager.heartRate)) bpm")
                                .font(.title2)
                                .bold()
                            Spacer()
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    // Today's Workout Preview
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Today's Workout")
                            .font(.headline)

                        Text("Full Body - Foundation")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        NavigationLink(destination: WorkoutsView()) {
                            Text("View Workout")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("Longevity Tracker")
            .onAppear {
                healthManager.requestAuthorization()
            }
        }
    }
}

struct MetricView: View {
    let title: String
    let value: String
    let unit: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(value)
                    .font(.title3)
                    .bold()
                Text(unit)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(8)
    }
}

#Preview {
    HomeView()
}
