import Foundation

public struct HomeViewModel: Equatable {
    public let title: String
    public let subtitle: String
    public let helperText: String
    public let primaryActionTitle: String

    public init(
        title: String = FirstRunCopy.title,
        subtitle: String = FirstRunCopy.subtitle,
        helperText: String = FirstRunCopy.helper,
        primaryActionTitle: String = FirstRunCopy.startButton
    ) {
        self.title = title
        self.subtitle = subtitle
        self.helperText = helperText
        self.primaryActionTitle = primaryActionTitle
    }
}

public struct HomeView {
    public let model: HomeViewModel

    public init(model: HomeViewModel = HomeViewModel()) {
        self.model = model
    }

    public func startTapped(using coordinator: AppCoordinator) {
        coordinator.startGuidedSession()
    }
}
