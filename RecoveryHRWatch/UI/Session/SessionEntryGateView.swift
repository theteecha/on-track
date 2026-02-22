import Foundation

public struct SessionEntryDecision: Equatable {
    public let allowed: Bool
    public let message: String
}

public struct SessionEntryGateViewModel: Equatable {
    public let canStart: Bool
    public let message: String

    public init(permissionState: HealthPermissionState) {
        switch permissionState {
        case .ready:
            self.canStart = true
            self.message = "You are ready to start your recovery dry run."
        case .denied:
            self.canStart = false
            self.message = "Heart rate access is denied. Re-enable permissions and try again."
        case .restricted:
            self.canStart = false
            self.message = "This watch is restricted from heart rate access."
        case .requesting:
            self.canStart = false
            self.message = "Requesting permission. Please wait."
        case .unknown:
            self.canStart = false
            self.message = "Permission not requested yet."
        }
    }
}

public struct SessionEntryGateView {
    public init() {}

    public func evaluate(permissionState: HealthPermissionState) -> SessionEntryDecision {
        let model = SessionEntryGateViewModel(permissionState: permissionState)
        return SessionEntryDecision(allowed: model.canStart, message: model.message)
    }

    public func canStartSession(permissionState: HealthPermissionState) -> Bool {
        evaluate(permissionState: permissionState).allowed
    }
}
