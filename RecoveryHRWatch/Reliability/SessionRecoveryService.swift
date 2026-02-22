import Foundation

public struct SessionRecoveryService {
    public init() {}

    public func capture(from state: GuidedFlowState) -> InterruptionSnapshot {
        InterruptionSnapshot(capturing: state)
    }

    public func availability(for snapshot: InterruptionSnapshot?) -> RecoveryAvailability {
        guard let snapshot else {
            return .none
        }

        if canResume(snapshot) {
            return .resumeOrRestart
        }

        return .restartOnly
    }

    public func preferredChoice(for snapshot: InterruptionSnapshot?) -> RecoveryChoice? {
        switch availability(for: snapshot) {
        case .none:
            return nil
        case .resumeOrRestart:
            return .resume
        case .restartOnly:
            return .restart
        }
    }

    public func resolveChoice(
        requested: RecoveryChoice,
        snapshot: InterruptionSnapshot?
    ) -> RecoveryChoice? {
        let availability = availability(for: snapshot)
        guard availability.choices.contains(requested) else {
            return nil
        }
        return requested
    }

    private func canResume(_ snapshot: InterruptionSnapshot) -> Bool {
        guard snapshot.wasRunning, !snapshot.wasComplete else {
            return false
        }

        guard snapshot.totalSteps > 0 else {
            return false
        }

        guard snapshot.stepIndex >= 0, snapshot.stepIndex < snapshot.totalSteps else {
            return false
        }

        let expectedPhase = orderedPhases[snapshot.stepIndex]
        guard expectedPhase == snapshot.phase else {
            return false
        }

        let expectedDuration = GuidedFlowStep.from(phase: snapshot.phase).durationSeconds
        guard snapshot.countdownRemaining >= 0, snapshot.countdownRemaining <= expectedDuration else {
            return false
        }

        return true
    }

    // Mirrors the guided flow order so snapshot validation stays deterministic and UI-independent.
    private var orderedPhases: [RecoveryPhase] {
        [.settleLying, .captureAverageOne, .standAndRise, .postPeakDrop, .settleStanding, .captureAverageFour, .complete]
    }
}
