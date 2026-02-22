import Foundation

public struct RecoveryPromptActionViewModel: Equatable {
    public let choice: RecoveryChoice
    public let title: String
    public let isPrimary: Bool

    public init(choice: RecoveryChoice, title: String, isPrimary: Bool) {
        self.choice = choice
        self.title = title
        self.isPrimary = isPrimary
    }
}

public struct RecoveryPromptViewModel: Equatable {
    public let title: String
    public let message: String
    public let actions: [RecoveryPromptActionViewModel]
    public let availability: RecoveryAvailability

    public init(
        title: String,
        message: String,
        actions: [RecoveryPromptActionViewModel],
        availability: RecoveryAvailability
    ) {
        self.title = title
        self.message = message
        self.actions = actions
        self.availability = availability
    }
}

public struct RecoveryPromptView {
    public let model: RecoveryPromptViewModel

    public init(model: RecoveryPromptViewModel) {
        self.model = model
    }
}
