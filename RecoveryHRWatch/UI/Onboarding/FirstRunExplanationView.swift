import Foundation

public struct FirstRunExplanationStepViewModel: Equatable {
    public let title: String
    public let body: String

    public init(title: String, body: String) {
        self.title = title
        self.body = body
    }
}

public struct FirstRunExplanationViewModel: Equatable {
    public let title: String
    public let intro: String
    public let steps: [FirstRunExplanationStepViewModel]
    public let reminder: String
    public let continueButtonTitle: String

    public init(
        title: String,
        intro: String,
        steps: [FirstRunExplanationStepViewModel],
        reminder: String,
        continueButtonTitle: String
    ) {
        self.title = title
        self.intro = intro
        self.steps = steps
        self.reminder = reminder
        self.continueButtonTitle = continueButtonTitle
    }
}

public struct FirstRunExplanationView {
    public init() {}

    public func render() -> FirstRunExplanationViewModel {
        FirstRunExplanationViewModel(
            title: FirstRunCopy.explanationTitle,
            intro: FirstRunCopy.explanationIntro,
            steps: [
                FirstRunExplanationStepViewModel(title: "Step 1", body: FirstRunCopy.explanationStep1),
                FirstRunExplanationStepViewModel(title: "Step 2", body: FirstRunCopy.explanationStep2),
                FirstRunExplanationStepViewModel(title: "Step 3-4", body: FirstRunCopy.explanationStep3),
                FirstRunExplanationStepViewModel(title: "Step 5-6", body: FirstRunCopy.explanationStep4)
            ],
            reminder: FirstRunCopy.explanationReminder,
            continueButtonTitle: FirstRunCopy.explanationContinueButton
        )
    }
}
