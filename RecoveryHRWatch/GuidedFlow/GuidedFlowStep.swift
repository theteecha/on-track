import Foundation

public struct GuidedFlowStep: Equatable {
    public let phase: RecoveryPhase
    public let title: String
    public let instruction: String
    public let durationSeconds: Int

    public init(
        phase: RecoveryPhase,
        title: String,
        instruction: String,
        durationSeconds: Int
    ) {
        self.phase = phase
        self.title = title
        self.instruction = instruction
        self.durationSeconds = durationSeconds
    }

    public static func from(phase: RecoveryPhase) -> GuidedFlowStep {
        switch phase {
        case .settleLying:
            return GuidedFlowStep(phase: phase, title: "Step 1", instruction: phase.prompt, durationSeconds: 60)
        case .captureAverageOne:
            return GuidedFlowStep(phase: phase, title: "Step 2", instruction: phase.prompt, durationSeconds: 120)
        case .standAndRise:
            return GuidedFlowStep(phase: phase, title: "Step 3", instruction: phase.prompt, durationSeconds: 45)
        case .postPeakDrop:
            return GuidedFlowStep(phase: phase, title: "Step 4", instruction: phase.prompt, durationSeconds: 45)
        case .settleStanding:
            return GuidedFlowStep(phase: phase, title: "Step 5", instruction: phase.prompt, durationSeconds: 45)
        case .captureAverageFour:
            return GuidedFlowStep(phase: phase, title: "Step 6", instruction: phase.prompt, durationSeconds: 60)
        case .complete:
            return GuidedFlowStep(phase: phase, title: "Complete", instruction: phase.prompt, durationSeconds: 0)
        }
    }
}
