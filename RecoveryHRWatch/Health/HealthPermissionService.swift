import Foundation

public protocol HealthAuthorizationProviding {
    func currentState() -> HealthPermissionState
    func requestAccess() async -> HealthPermissionState
}

public struct DefaultHealthAuthorizationProvider: HealthAuthorizationProviding {
    public init() {}

    public func currentState() -> HealthPermissionState {
        .unknown
    }

    public func requestAccess() async -> HealthPermissionState {
        .ready
    }
}

public actor HealthPermissionService {
    private let provider: HealthAuthorizationProviding
    private(set) var permissionState: HealthPermissionState

    public init(provider: HealthAuthorizationProviding = DefaultHealthAuthorizationProvider()) {
        self.provider = provider
        self.permissionState = provider.currentState()
    }

    public func refresh() {
        permissionState = provider.currentState()
    }

    public func requestAuthorization() async -> HealthPermissionState {
        permissionState = .requesting
        let result = await provider.requestAccess()
        permissionState = result
        return result
    }
}
