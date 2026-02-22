import Foundation

public struct GuidedSessionViewModel: Equatable {
    public let title: String
    public let instruction: String
    public let countdown: String
    public let phaseSummary: String
    public let isComplete: Bool

    public init(
        title: String,
        instruction: String,
        countdown: String,
        phaseSummary: String,
        isComplete: Bool
    ) {
        self.title = title
        self.instruction = instruction
        self.countdown = countdown
        self.phaseSummary = phaseSummary
        self.isComplete = isComplete
    }
}

public final class GuidedSessionView {
    private let controller: GuidedFlowController

    public init(controller: GuidedFlowController) {
        self.controller = controller
    }

    public func start() -> GuidedSessionViewModel {
        let state = controller.start()
        return render(from: state)
    }

    public func advance() -> GuidedSessionViewModel {
        let state = controller.advance()
        return render(from: state)
    }

    public func renderCurrent() -> GuidedSessionViewModel {
        render(from: controller.currentState())
    }

    private func render(from state: GuidedFlowState) -> GuidedSessionViewModel {
        GuidedSessionViewModel(
            title: GuidedPromptFormatter.title(for: state.currentStep),
            instruction: GuidedPromptFormatter.instruction(for: state.currentStep),
            countdown: GuidedPromptFormatter.countdownLabel(seconds: state.countdownRemaining),
            phaseSummary: GuidedPromptFormatter.phaseSummary(for: state.currentStep, index: state.stepIndex, total: state.totalSteps),
            isComplete: state.isComplete
        )
    }
}
