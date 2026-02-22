import Foundation

public struct GuidedSessionRoute {
    private let gate = SessionEntryGateView()
    private let resultsRoute: ResultsRoute

    public init(resultsRoute: ResultsRoute = ResultsRoute()) {
        self.resultsRoute = resultsRoute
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
}
