import Foundation

public struct GuidedSessionRoute {
    private let gate = SessionEntryGateView()
    private let resultsRoute: ResultsRoute
    private let recoveryRoute: RecoveryRoute
    private let recoveryService: SessionRecoveryService

    public init(
        resultsRoute: ResultsRoute = ResultsRoute(),
        recoveryRoute: RecoveryRoute = RecoveryRoute(),
        recoveryService: SessionRecoveryService = SessionRecoveryService()
    ) {
        self.resultsRoute = resultsRoute
        self.recoveryRoute = recoveryRoute
        self.recoveryService = recoveryService
    }

    public func startIfAllowed(
        permissionState: HealthPermissionState,
        controller: GuidedFlowController,
        feedback: TransitionFeedbackCoordinator
    ) -> GuidedSessionViewModel? {
        let decision = gate.evaluate(permissionState: permissionState)
        guard decision.allowed else {
            return nil
        }

        let view = GuidedSessionView(controller: controller)
        let model = view.start()
        feedback.handleTransition(to: controller.currentState().currentStep.phase)
        return model
    }

    public func completeSession(
        output: SessionMetricOutput,
        completedAt: Date,
        coordinator: AppCoordinator
    ) -> ResultsViewModel {
        resultsRoute.start(output: output, completedAt: completedAt, coordinator: coordinator)
    }

    public func interruptionSnapshot(controller: GuidedFlowController) -> InterruptionSnapshot {
        recoveryService.capture(from: controller.currentState())
    }

    public func presentRecoveryPrompt(
        controller: GuidedFlowController,
        coordinator: AppCoordinator
    ) -> RecoveryPromptViewModel {
        let snapshot = interruptionSnapshot(controller: controller)
        return recoveryRoute.start(snapshot: snapshot, coordinator: coordinator)
    }
}
