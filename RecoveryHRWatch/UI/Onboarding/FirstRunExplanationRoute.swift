import Foundation

public struct FirstRunExplanationRoute {
    private let view: FirstRunExplanationView

    public init(view: FirstRunExplanationView = FirstRunExplanationView()) {
        self.view = view
    }

    public func start(coordinator: AppCoordinator) -> FirstRunExplanationViewModel {
        coordinator.showFirstRunExplanation()
        return view.render()
    }

    public func continueToGuidedSession(
        coordinator: AppCoordinator,
        firstRunStore: any FirstRunExperienceStore
    ) {
        firstRunStore.markFirstRunExplanationSeen()
        coordinator.startGuidedSession()
    }
}
