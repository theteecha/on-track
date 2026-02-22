import Foundation

public protocol HapticNotifying {
    func notifyTransition(to phase: RecoveryPhase)
}

public final class HapticNotifier: HapticNotifying {
    public private(set) var deliveredTransitions: [RecoveryPhase] = []

    public init() {}

    public func notifyTransition(to phase: RecoveryPhase) {
        deliveredTransitions.append(phase)
    }
}
