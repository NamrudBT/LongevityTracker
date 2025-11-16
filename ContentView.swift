import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }
            WorkoutsView()
                .tabItem { Label("Workouts", systemImage: "figure.walk") }
            LongevityProgressView()
                .tabItem { Label("Progress", systemImage: "chart.bar") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
        .tint(.blue)
        .preferredColorScheme(.dark)
    }
}
