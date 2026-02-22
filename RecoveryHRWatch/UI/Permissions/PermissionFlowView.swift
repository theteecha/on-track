import Foundation

public struct PermissionFlowViewModel: Equatable {
    public let title: String
    public let body: String
    public let primaryButton: String

    public init() {
        self.title = "Heart Rate Access"
        self.body = "We need heart rate access to guide your recovery check."
        self.primaryButton = "Allow Access"
    }
}

public struct PermissionFlowView {
    public let model = PermissionFlowViewModel()

    public init() {}

    public func requestAccess(using service: HealthPermissionService) async -> HealthPermissionState {
        await service.requestAuthorization()
    }
}
