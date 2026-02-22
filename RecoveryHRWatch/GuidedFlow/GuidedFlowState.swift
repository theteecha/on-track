import Foundation

public struct GuidedFlowState: Equatable {
    public let currentStep: GuidedFlowStep
    public let stepIndex: Int
    public let totalSteps: Int
    public let countdownRemaining: Int
    public let isRunning: Bool
    public let isComplete: Bool

    public init(
        currentStep: GuidedFlowStep,
        stepIndex: Int,
        totalSteps: Int,
        countdownRemaining: Int,
        isRunning: Bool,
        isComplete: Bool
    ) {
        self.currentStep = currentStep
        self.stepIndex = stepIndex
        self.totalSteps = totalSteps
        self.countdownRemaining = countdownRemaining
        self.isRunning = isRunning
        self.isComplete = isComplete
    }
}
