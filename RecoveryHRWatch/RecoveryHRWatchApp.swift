import Foundation

public struct RecoveryHRWatchApp {
    public let coordinator: AppCoordinator

    public init(coordinator: AppCoordinator = AppCoordinator()) {
        self.coordinator = coordinator
    }
}
