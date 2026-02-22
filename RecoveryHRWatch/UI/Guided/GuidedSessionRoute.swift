import Foundation

public struct GuidedSessionRoute {
    private let gate = SessionEntryGateView()

    public init() {}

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
}
