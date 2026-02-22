import XCTest
@testable import RecoveryHRWatch

private struct MockAuthProvider: HealthAuthorizationProviding {
    let current: HealthPermissionState
    let requested: HealthPermissionState

    func currentState() -> HealthPermissionState { current }
    func requestAccess() async -> HealthPermissionState { requested }
}

final class HealthPermissionFlowTests: XCTestCase {
    func testServiceStartsWithProviderCurrentState() async {
        let service = HealthPermissionService(provider: MockAuthProvider(current: .denied, requested: .ready))
        let state = await service.permissionState
        XCTAssertEqual(state, .denied)
    }

    func testRequestAuthorizationTransitionsToRequestedState() async {
        let service = HealthPermissionService(provider: MockAuthProvider(current: .unknown, requested: .ready))

        let result = await service.requestAuthorization()
        let state = await service.permissionState

        XCTAssertEqual(result, .ready)
        XCTAssertEqual(state, .ready)
    }

    func testRecoveryModelForDeniedStateSupportsRetry() {
        let viewModel = PermissionRecoveryViewModel(state: .denied)
        XCTAssertTrue(viewModel.canRetry)
        XCTAssertEqual(viewModel.title, "Permission Needed")
    }

    func testRecoveryModelForRestrictedStateDisablesRetry() {
        let viewModel = PermissionRecoveryViewModel(state: .restricted)
        XCTAssertFalse(viewModel.canRetry)
    }
}
