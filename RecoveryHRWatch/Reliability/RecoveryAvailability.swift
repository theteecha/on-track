import Foundation

public enum RecoveryAvailability: Equatable {
    case none
    case restartOnly
    case resumeOrRestart

    public var choices: [RecoveryChoice] {
        switch self {
        case .none:
            return []
        case .restartOnly:
            return [.restart]
        case .resumeOrRestart:
            return [.resume, .restart]
        }
    }

    public var allowsResume: Bool {
        self == .resumeOrRestart
    }
}
