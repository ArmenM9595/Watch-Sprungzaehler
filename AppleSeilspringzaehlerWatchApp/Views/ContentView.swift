import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var sessionStore: SessionStore
    @StateObject private var workout = WorkoutViewModel()

    var body: some View {
        tabs
    }

    @ViewBuilder
    private var tabs: some View {
        let tabView = TabView {
            WorkoutView(workout: workout) { session in
                sessionStore.add(session)
            }

            HistoryView()
                .environmentObject(sessionStore)
        }

        #if os(watchOS)
        tabView.tabViewStyle(.page)
        #else
        tabView
        #endif
    }
}
