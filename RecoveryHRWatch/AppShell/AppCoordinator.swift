import Foundation

public enum AppRoute: Equatable {
    case home
    case sessionEntry
    case guidedSession
    case results(SessionResultPayload)
    case historyList
}

public final class AppCoordinator {
    public private(set) var route: AppRoute

    public init(initialRoute: AppRoute = .home) {
        self.route = initialRoute
    }

    public func startSession() {
        route = .sessionEntry
    }

    public func startGuidedSession() {
        route = .guidedSession
    }

    public func showResults(_ payload: SessionResultPayload) {
        route = .results(payload)
    }

    public func showHistoryList() {
        route = .historyList
    }

    public func returnHome() {
        route = .home
    }
}
