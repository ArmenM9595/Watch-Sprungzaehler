import Foundation

struct JumpSession: Identifiable, Codable, Equatable {
    let id: UUID
    let startedAt: Date
    let endedAt: Date
    let activeDuration: TimeInterval
    let jumpCount: Int

    var duration: TimeInterval {
        activeDuration
    }

    init(id: UUID = UUID(), startedAt: Date, endedAt: Date, activeDuration: TimeInterval, jumpCount: Int) {
        self.id = id
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.activeDuration = activeDuration
        self.jumpCount = jumpCount
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        startedAt = try container.decode(Date.self, forKey: .startedAt)
        endedAt = try container.decode(Date.self, forKey: .endedAt)
        jumpCount = try container.decode(Int.self, forKey: .jumpCount)
        activeDuration = try container.decodeIfPresent(TimeInterval.self, forKey: .activeDuration)
            ?? endedAt.timeIntervalSince(startedAt)
    }
}
