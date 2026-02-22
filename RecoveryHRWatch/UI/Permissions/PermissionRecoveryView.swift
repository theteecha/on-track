import Foundation

public struct PermissionRecoveryViewModel: Equatable {
    public let title: String
    public let guidance: String
    public let canRetry: Bool

    public init(state: HealthPermissionState) {
        switch state {
        case .denied:
            self.title = "Permission Needed"
            self.guidance = "Turn on heart rate access in Health permissions, then try again."
            self.canRetry = true
        case .restricted:
            self.title = "Permission Restricted"
            self.guidance = "This watch cannot share heart rate data because of restrictions."
            self.canRetry = false
        default:
            self.title = "Permission Ready"
            self.guidance = "Heart rate access is ready. You can start."
            self.canRetry = false
        }
    }
}
