import Foundation

public enum GuidedPromptFormatter {
    public static func title(for step: GuidedFlowStep) -> String {
        step.title
    }

    public static func instruction(for step: GuidedFlowStep) -> String {
        step.instruction
    }

    public static func countdownLabel(seconds: Int) -> String {
        let minutes = seconds / 60
        let remainder = seconds % 60
        return String(format: "%d:%02d remaining", minutes, remainder)
    }

    public static func phaseSummary(for step: GuidedFlowStep, index: Int, total: Int) -> String {
        "Step \(index + 1) of \(total): \(step.phase)"
    }
}
