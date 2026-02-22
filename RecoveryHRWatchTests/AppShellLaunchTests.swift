import XCTest
@testable import RecoveryHRWatch

final class AppShellLaunchTests: XCTestCase {
    func testCoordinatorDefaultsToHomeRoute() {
        let coordinator = AppCoordinator()
        XCTAssertEqual(coordinator.route, .home)
    }

    func testStartActionMovesToSessionEntry() {
        let coordinator = AppCoordinator()
        let view = HomeView()

        view.startTapped(using: coordinator)

        XCTAssertEqual(coordinator.route, .guidedSession)
    }

    func testHomeViewModelUsesSinglePrimaryActionTitle() {
        let model = HomeViewModel()
        XCTAssertEqual(model.primaryActionTitle, "Start Recovery")
    }

    func testCoordinatorCanNavigateToHistoryList() {
        let coordinator = AppCoordinator()

        coordinator.showHistoryList()

        XCTAssertEqual(coordinator.route, .historyList)
    }
}
