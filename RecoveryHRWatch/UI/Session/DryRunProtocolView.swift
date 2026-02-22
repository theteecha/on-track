import Foundation

public struct DryRunProtocolViewModel: Equatable {
    public let currentPrompt: String
    public let currentPhase: RecoveryPhase
    public let isComplete: Bool

    public init(engine: DryRunProtocolEngine) {
        self.currentPhase = engine.currentPhase
        self.currentPrompt = engine.currentPhase.prompt
        self.isComplete = engine.isComplete
    }
}

public struct DryRunProtocolView {
    private let engine: DryRunProtocolEngine

    public init(engine: DryRunProtocolEngine) {
        self.engine = engine
    }

    public func render() -> DryRunProtocolViewModel {
        DryRunProtocolViewModel(engine: engine)
    }

    @discardableResult
    public func advance() -> DryRunProtocolViewModel {
        _ = engine.advance()
        return DryRunProtocolViewModel(engine: engine)
    }
}
