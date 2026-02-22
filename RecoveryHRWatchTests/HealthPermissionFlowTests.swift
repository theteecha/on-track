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
        XCTAssertEqual(viewModel.guidance, "Turn on heart rate access in Health permissions, then try again.")
    }

    func testRecoveryModelForRestrictedStateDisablesRetry() {
        let viewModel = PermissionRecoveryViewModel(state: .restricted)
        XCTAssertFalse(viewModel.canRetry)
        XCTAssertEqual(viewModel.guidance, "This watch cannot share heart rate data because of restrictions.")
    }

    func testPermissionFlowViewUsesPlainLanguagePrompt() {
        let model = PermissionFlowViewModel()

        XCTAssertEqual(model.title, "Heart Rate Access")
        XCTAssertEqual(
            model.body,
            "Allow heart rate access so the watch can guide and record your recovery check."
        )
        XCTAssertEqual(model.primaryButton, "Allow Access")
    }
}
