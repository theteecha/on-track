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
        return String(format: "%d:%02d left", minutes, remainder)
    }

    public static func phaseSummary(for step: GuidedFlowStep, index: Int, total: Int) -> String {
        "Step \(index + 1) of \(total) - \(phaseLabel(for: step.phase))"
    }

    private static func phaseLabel(for phase: RecoveryPhase) -> String {
        switch phase {
        case .settleLying:
            return "Lie Flat"
        case .captureAverageOne:
            return "HR 1 Average"
        case .standAndRise:
            return "Stand and Rise"
        case .postPeakDrop:
            return "Post-Peak Drop"
        case .settleStanding:
            return "Settle Standing"
        case .captureAverageFour:
            return "HR 4 Average"
        case .complete:
            return "Complete"
        }
    }
}
