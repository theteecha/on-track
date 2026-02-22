import Foundation

public struct HRSample: Equatable {
    public let bpm: Int
    public let timestamp: Date
    public let quality: HRSampleQuality

    public init(
        bpm: Int,
        timestamp: Date,
        quality: HRSampleQuality = .normal
    ) {
        self.bpm = bpm
        self.timestamp = timestamp
        self.quality = quality
    }

    public var isValidBPM: Bool {
        bpm > 0
    }
}
