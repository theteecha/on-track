import Foundation

public enum HRStreamEvent: Equatable {
    case streamStarted(at: Date)
    case sampleReceived(HRSample)
    case gapDetected(at: Date, expectedWithinSeconds: TimeInterval)
    case streamStopped(at: Date)
}
