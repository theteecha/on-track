import Foundation

public enum AppRoute: Equatable {
    case home
    case sessionEntry
}

public final class AppCoordinator {
    public private(set) var route: AppRoute

    public init(initialRoute: AppRoute = .home) {
        self.route = initialRoute
    }

    public func startSession() {
        route = .sessionEntry
    }

    public func returnHome() {
        route = .home
    }
}
