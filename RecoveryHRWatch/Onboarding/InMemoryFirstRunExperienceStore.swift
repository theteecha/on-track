import Foundation

public final class InMemoryFirstRunExperienceStore: FirstRunExperienceStore {
    private var hasSeenExplanation: Bool

    public init(hasSeenExplanation: Bool = false) {
        self.hasSeenExplanation = hasSeenExplanation
    }

    public func hasSeenFirstRunExplanation() -> Bool {
        hasSeenExplanation
    }

    public func markFirstRunExplanationSeen() {
        hasSeenExplanation = true
    }
}
