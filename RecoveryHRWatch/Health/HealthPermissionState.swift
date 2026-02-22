import Foundation

public enum HealthPermissionState: Equatable {
    case unknown
    case requesting
    case ready
    case denied
    case restricted
}
