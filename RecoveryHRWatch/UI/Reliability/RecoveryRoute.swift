import Foundation

public struct RecoveryRoute {
    private let service: SessionRecoveryService

    public init(service: SessionRecoveryService = SessionRecoveryService()) {
        self.service = service
    }

    public func start(
        snapshot: InterruptionSnapshot,
        coordinator: AppCoordinator
    ) -> RecoveryPromptViewModel {
        coordinator.showRecovery(snapshot)
        return render(snapshot: snapshot)
    }

    public func render(snapshot: InterruptionSnapshot) -> RecoveryPromptViewModel {
        let availability = service.availability(for: snapshot)
        let actions = availability.choices.map { choice in
            RecoveryPromptActionViewModel(
                choice: choice,
                title: title(for: choice),
                isPrimary: choice == service.preferredChoice(for: snapshot)
            )
        }

        return RecoveryPromptViewModel(
            title: "Session Interrupted",
            message: message(for: availability),
            actions: actions,
            availability: availability
        )
    }

    public func apply(
        choice: RecoveryChoice,
        snapshot: InterruptionSnapshot,
        controller: GuidedFlowController,
        coordinator: AppCoordinator,
        feedback: TransitionFeedbackCoordinator? = nil
    ) -> GuidedSessionViewModel? {
        guard let resolvedChoice = service.resolveChoice(requested: choice, snapshot: snapshot) else {
            return nil
        }

        coordinator.startGuidedSession()
        let view = GuidedSessionView(controller: controller)

        switch resolvedChoice {
        case .resume:
            guard let restored = controller.restore(from: snapshot) else {
                return nil
            }
            feedback?.handleTransition(to: restored.currentStep.phase)
            return view.renderCurrent()
        case .restart:
            _ = controller.reset()
            let model = view.start()
            feedback?.handleTransition(to: controller.currentState().currentStep.phase)
            return model
        }
    }

    private func title(for choice: RecoveryChoice) -> String {
        switch choice {
        case .resume:
            return "Resume"
        case .restart:
            return "Restart"
        }
    }

    private func message(for availability: RecoveryAvailability) -> String {
        switch availability {
        case .none:
            return "No interrupted session is available to recover."
        case .restartOnly:
            return "Your last session can't be resumed safely. Restart from Step 1."
        case .resumeOrRestart:
            return "Resume where you left off or restart from Step 1."
        }
    }
}
