import Foundation

public final class GuidedFlowController {
    private let engine: DryRunProtocolEngine
    private var isRunning = false
    private var countdownRemaining = 0

    public init(engine: DryRunProtocolEngine = DryRunProtocolEngine()) {
        self.engine = engine
        self.countdownRemaining = GuidedFlowStep.from(phase: engine.currentPhase).durationSeconds
    }

    public func start() -> GuidedFlowState {
        isRunning = true
        return currentState()
    }

    @discardableResult
    public func advance() -> GuidedFlowState {
        _ = engine.advance()
        countdownRemaining = GuidedFlowStep.from(phase: engine.currentPhase).durationSeconds
        if engine.isComplete {
            isRunning = false
        }
        return currentState()
    }

    @discardableResult
    public func tick(seconds: Int = 1) -> GuidedFlowState {
        guard isRunning, !engine.isComplete else {
            return currentState()
        }
        countdownRemaining = max(0, countdownRemaining - seconds)
        return currentState()
    }

    public func reset() -> GuidedFlowState {
        engine.reset()
        isRunning = false
        countdownRemaining = GuidedFlowStep.from(phase: engine.currentPhase).durationSeconds
        return currentState()
    }

    @discardableResult
    public func restore(from snapshot: InterruptionSnapshot) -> GuidedFlowState? {
        guard engine.restore(snapshot: DryRunSnapshot(phase: snapshot.phase, isComplete: snapshot.wasComplete)) != nil else {
            return nil
        }

        countdownRemaining = snapshot.countdownRemaining
        isRunning = snapshot.wasRunning && !snapshot.wasComplete
        return currentState()
    }

    public func currentState() -> GuidedFlowState {
        let step = GuidedFlowStep.from(phase: engine.currentPhase)
        let stepOrder: [RecoveryPhase] = [.settleLying, .captureAverageOne, .standAndRise, .postPeakDrop, .settleStanding, .captureAverageFour, .complete]
        let index = stepOrder.firstIndex(of: step.phase) ?? 0

        return GuidedFlowState(
            currentStep: step,
            stepIndex: index,
            totalSteps: stepOrder.count,
            countdownRemaining: countdownRemaining,
            isRunning: isRunning,
            isComplete: engine.isComplete
        )
    }
}
