import SwiftUI

struct SessionRow: View {
    let session: JumpSession

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(DisplayFormatters.sessionDate.string(from: session.startedAt))
                .font(.caption2)
                .foregroundColor(.gray)

            HStack(alignment: .firstTextBaseline) {
                Text("\(session.jumpCount)")
                    .font(.system(.title3, design: .rounded).weight(.semibold))

                Text("Spruenge")
                    .font(.caption)
                    .foregroundColor(.gray)

                Spacer(minLength: 6)

                Text(DisplayFormatters.duration(session.duration))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 3)
    }
}
