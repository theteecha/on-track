import Foundation

public struct InterruptionSnapshot: Equatable {
    public let phase: RecoveryPhase
    public let stepIndex: Int
    public let totalSteps: Int
    public let countdownRemaining: Int
    public let wasRunning: Bool
    public let wasComplete: Bool

    public init(
        phase: RecoveryPhase,
        stepIndex: Int,
        totalSteps: Int,
        countdownRemaining: Int,
        wasRunning: Bool,
        wasComplete: Bool
    ) {
        self.phase = phase
        self.stepIndex = stepIndex
        self.totalSteps = totalSteps
        self.countdownRemaining = countdownRemaining
        self.wasRunning = wasRunning
        self.wasComplete = wasComplete
    }

    public init(capturing state: GuidedFlowState) {
        self.init(
            phase: state.currentStep.phase,
            stepIndex: state.stepIndex,
            totalSteps: state.totalSteps,
            countdownRemaining: state.countdownRemaining,
            wasRunning: state.isRunning,
            wasComplete: state.isComplete
        )
    }
}
