import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var sessionStore: SessionStore
    @StateObject private var workout = WorkoutViewModel()
    @StateObject private var settings = CalibrationSettings()

    var body: some View {
        tabs
    }

    @ViewBuilder
    private var tabs: some View {
        let tabView = TabView {
            WorkoutView(workout: workout, settings: settings) { session in
                sessionStore.add(session)
            }

            HistoryView()
                .environmentObject(sessionStore)

            SettingsView(settings: settings)
        }

        #if os(watchOS)
        tabView.tabViewStyle(.page)
        #else
        tabView
        #endif
    }
}
