import Foundation

public enum AppRoute: Equatable {
    case home
    case sessionEntry
    case firstRunExplanation
    case guidedSession
    case recovery(InterruptionSnapshot)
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

    public func showFirstRunExplanation() {
        route = .firstRunExplanation
    }

    public func showResults(_ payload: SessionResultPayload) {
        route = .results(payload)
    }

    public func showRecovery(_ snapshot: InterruptionSnapshot) {
        route = .recovery(snapshot)
    }

    public func showHistoryList() {
        route = .historyList
    }

    public func returnHome() {
        route = .home
    }
}
