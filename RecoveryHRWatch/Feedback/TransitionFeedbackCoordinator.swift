import Foundation

public final class TransitionFeedbackCoordinator {
    private let notifier: HapticNotifying
    private var lastPhase: RecoveryPhase?

    public init(notifier: HapticNotifying) {
        self.notifier = notifier
    }

    public func handleTransition(to phase: RecoveryPhase) {
        guard lastPhase != phase else { return }
        lastPhase = phase
        notifier.notifyTransition(to: phase)
    }
}
