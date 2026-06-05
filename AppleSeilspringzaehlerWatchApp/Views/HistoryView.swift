import SwiftUI

struct HistoryView: View {
    @EnvironmentObject private var sessionStore: SessionStore

    var body: some View {
        NavigationView {
            Group {
                if sessionStore.sessions.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "figure.run")
                            .font(.title2)
                            .foregroundColor(.gray)

                        Text("Keine Trainings")
                            .font(.headline)

                        Text("Gestoppte Einheiten erscheinen hier.")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 12)
                } else {
                    List {
                        summary

                        ForEach(sessionStore.sessions) { session in
                            SessionRow(session: session)
                        }
                        .onDelete(perform: sessionStore.delete)
                    }
                }
            }
            .navigationTitle("Verlauf")
        }
    }

    private var summary: some View {
        let totalJumps = sessionStore.sessions.reduce(0) { $0 + $1.jumpCount }
        let totalDuration = sessionStore.sessions.reduce(0) { $0 + $1.duration }

        return VStack(alignment: .leading, spacing: 4) {
            Text("Gesamt")
                .font(.caption2)
                .foregroundColor(.gray)
                .textCase(.uppercase)

            HStack {
                Label("\(totalJumps)", systemImage: "number")
                Spacer(minLength: 8)
                Text(DisplayFormatters.duration(totalDuration))
            }
            .font(.caption)
        }
        .padding(.vertical, 4)
    }
}
