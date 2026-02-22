import Foundation

public enum RecoveryPhase: CaseIterable, Equatable {
    case settleLying
    case captureAverageOne
    case standAndRise
    case postPeakDrop
    case settleStanding
    case captureAverageFour
    case complete

    public var prompt: String {
        switch self {
        case .settleLying:
            return "Lie flat for 1 minute to let your heart rate settle."
        case .captureAverageOne:
            return "Collect heart rate for 2 minutes. This average is HR 1."
        case .standAndRise:
            return "Stand up and watch your heart rate climb. Peak is HR 2."
        case .postPeakDrop:
            return "After peak, watch your heart rate drop. Lowest value is HR 3."
        case .settleStanding:
            return "Remain standing 30-45 seconds to settle."
        case .captureAverageFour:
            return "Collect final 1-minute average. This is HR 4."
        case .complete:
            return "Dry run complete."
        }
    }
}
