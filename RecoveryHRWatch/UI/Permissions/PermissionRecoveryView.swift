import Foundation

public struct PermissionRecoveryViewModel: Equatable {
    public let title: String
    public let guidance: String
    public let canRetry: Bool

    public init(state: HealthPermissionState) {
        switch state {
        case .denied:
            self.title = "Permission Needed"
            self.guidance = "Allow heart rate access in Health permissions, then try again."
            self.canRetry = true
        case .restricted:
            self.title = "Permission Restricted"
            self.guidance = "This watch is restricted from sharing heart rate data."
            self.canRetry = false
        default:
            self.title = "Permission Ready"
            self.guidance = "You can start your recovery session."
            self.canRetry = false
        }
    }
}
