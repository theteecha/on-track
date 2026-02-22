import Foundation

public struct DryRunSnapshot: Equatable {
    public let phase: RecoveryPhase
    public let isComplete: Bool

    public init(phase: RecoveryPhase, isComplete: Bool) {
        self.phase = phase
        self.isComplete = isComplete
    }
}

public final class DryRunProtocolEngine {
    private let orderedPhases: [RecoveryPhase] = [
        .settleLying,
        .captureAverageOne,
        .standAndRise,
        .postPeakDrop,
        .settleStanding,
        .captureAverageFour,
        .complete
    ]

    private var index = 0

    public init() {}

    public var currentPhase: RecoveryPhase {
        orderedPhases[index]
    }

    public var isComplete: Bool {
        currentPhase == .complete
    }

    @discardableResult
    public func advance() -> DryRunSnapshot {
        if index < orderedPhases.count - 1 {
            index += 1
        }
        return snapshot()
    }

    public func reset() {
        index = 0
    }

    @discardableResult
    public func restore(snapshot: DryRunSnapshot) -> DryRunSnapshot? {
        guard let restoredIndex = orderedPhases.firstIndex(of: snapshot.phase) else {
            return nil
        }
        index = restoredIndex
        return self.snapshot()
    }

    public func snapshot() -> DryRunSnapshot {
        DryRunSnapshot(phase: currentPhase, isComplete: isComplete)
    }
}
