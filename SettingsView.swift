import SwiftUI
import AuthenticationServices

struct SettingsView: View {
    @StateObject private var garminManager: GarminManager
    @State private var showingGarminSetup = false
    @State private var garminClientId = ""

    init() {
        // Load client ID from UserDefaults or use placeholder
        let clientId = UserDefaults.standard.string(forKey: "garmin_client_id") ?? ""
        _garminManager = StateObject(wrappedValue: GarminManager(clientId: clientId))
        _garminClientId = State(initialValue: clientId)
    }

    var body: some View {
        NavigationView {
            Form {
                // Garmin Integration Section
                Section(header: Text("Garmin Integration")) {
                    if garminManager.isAuthorized {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text("Connected")
                        }

                        Button("Disconnect") {
                            // Clear tokens
                            garminManager.isAuthorized = false
                            garminManager.accessToken = nil
                            garminManager.refreshToken = nil
                            KeychainHelper.save(key: "garmin_access_token", value: "")
                            KeychainHelper.save(key: "garmin_refresh_token", value: "")
                        }
                        .foregroundColor(.red)
                    } else {
                        if garminClientId.isEmpty {
                            Button("Setup Garmin API") {
                                showingGarminSetup = true
                            }
                        } else {
                            Button("Connect to Garmin") {
                                // Note: This won't work in preview/simulator without proper context
                                // garminManager.authorize(presentationContext: self)
                            }
                        }
                    }
                }

                // Health Data Section
                Section(header: Text("Health Data")) {
                    NavigationLink(destination: HealthDataSettingsView()) {
                        Text("HealthKit Permissions")
                    }

                    NavigationLink(destination: BLESettingsView()) {
                        Text("Bluetooth Devices")
                    }
                }

                // Program Settings
                Section(header: Text("Program")) {
                    NavigationLink(destination: SafetyRulesView()) {
                        Text("Safety Rules")
                    }

                    NavigationLink(destination: ExerciseDatabaseView()) {
                        Text("Exercise Database")
                    }
                }

                // App Information
                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    Link("Privacy Policy", destination: URL(string: "https://example.com/privacy")!)
                    Link("Terms of Service", destination: URL(string: "https://example.com/terms")!)
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingGarminSetup) {
                GarminSetupView(clientId: $garminClientId, isPresented: $showingGarminSetup)
            }
        }
    }
}

struct GarminSetupView: View {
    @Binding var clientId: String
    @Binding var isPresented: Bool

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Garmin API Setup")) {
                    Text("Register at developer.garmin.com to get your Client ID")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("Client ID", text: $clientId)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                }

                Section {
                    Button("Save") {
                        UserDefaults.standard.set(clientId, forKey: "garmin_client_id")
                        isPresented = false
                    }
                    .disabled(clientId.isEmpty)
                }
            }
            .navigationTitle("Garmin Setup")
            .navigationBarItems(trailing: Button("Cancel") {
                isPresented = false
            })
        }
    }
}

struct HealthDataSettingsView: View {
    var body: some View {
        List {
            Text("Manage HealthKit permissions in iOS Settings > Health > Data Access & Devices > Longevity Tracker")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .navigationTitle("HealthKit")
    }
}

struct BLESettingsView: View {
    var body: some View {
        List {
            Text("Bluetooth permissions can be managed in iOS Settings > Bluetooth")
                .font(.caption)
                .foregroundColor(.secondary)

            Text("Currently scanning for Whoop devices")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .navigationTitle("Bluetooth")
    }
}

struct SafetyRulesView: View {
    var body: some View {
        List {
            ForEach(program.masterOverview.safetyRules, id: \.self) { rule in
                Text(rule)
                    .font(.caption)
                    .padding(.vertical, 4)
            }
        }
        .navigationTitle("Safety Rules")
    }
}

struct ExerciseDatabaseView: View {
    @State private var searchText = ""
    @State private var filterStatus = "All"

    var filteredExercises: [ExerciseDB] {
        let statusFiltered = filterStatus == "All" ? program.exerciseDatabase : program.exerciseDatabase.filter { $0.status == filterStatus }

        if searchText.isEmpty {
            return statusFiltered
        } else {
            return statusFiltered.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    var body: some View {
        VStack {
            Picker("Filter", selection: $filterStatus) {
                Text("All").tag("All")
                Text("Safe").tag("SAFE")
                Text("Avoid").tag("AVOID")
                Text("Caution").tag("CAUTION")
            }
            .pickerStyle(.segmented)
            .padding()

            List(filteredExercises, id: \.name) { exercise in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(exercise.name)
                            .font(.subheadline)
                            .bold()
                        Spacer()
                        Text(exercise.status)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(statusColor(for: exercise.status))
                            .foregroundColor(.white)
                            .cornerRadius(4)
                    }

                    Text(exercise.group)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(exercise.rationale)
                        .font(.caption)
                        .foregroundColor(.orange)
                        .italic()

                    if let alternative = exercise.alternative {
                        Text("Alternative: \(alternative)")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
                .padding(.vertical, 4)
            }
            .searchable(text: $searchText, prompt: "Search exercises")
        }
        .navigationTitle("Exercise Database")
    }

    func statusColor(for status: String) -> Color {
        switch status {
        case "SAFE":
            return .green
        case "AVOID":
            return .red
        case "CAUTION":
            return .orange
        default:
            return .gray
        }
    }
}

#Preview {
    SettingsView()
}
