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

    func testHomeViewModelUsesPlainLanguageHelperCopy() {
        let model = HomeViewModel()

        XCTAssertEqual(model.title, "Recovery Check")
        XCTAssertEqual(model.subtitle, "Run a guided recovery check after your workout.")
        XCTAssertEqual(model.helperText, "The watch guides each step and timing cue for you.")
    }

    func testCoordinatorCanNavigateToHistoryList() {
        let coordinator = AppCoordinator()

        coordinator.showHistoryList()

        XCTAssertEqual(coordinator.route, .historyList)
    }

    func testCoordinatorCanNavigateToFirstRunExplanation() {
        let coordinator = AppCoordinator()

        coordinator.showFirstRunExplanation()

        XCTAssertEqual(coordinator.route, .firstRunExplanation)
    }

    func testHomeStartWithReturningUserStoreStartsGuidedSession() {
        let coordinator = AppCoordinator()
        let store = InMemoryFirstRunExperienceStore(hasSeenExplanation: true)
        let view = HomeView()

        let result = view.startTapped(using: coordinator, firstRunStore: store)

        XCTAssertEqual(result, .startedGuidedSession)
        XCTAssertEqual(coordinator.route, .guidedSession)
    }

    func testHomeStartWithFirstRunStoreShowsExplanationRoute() {
        let coordinator = AppCoordinator()
        let store = InMemoryFirstRunExperienceStore(hasSeenExplanation: false)
        let view = HomeView()

        let result = view.startTapped(using: coordinator, firstRunStore: store)

        guard case .showedFirstRunExplanation(let model) = result else {
            return XCTFail("Expected first-run explanation route")
        }
        XCTAssertEqual(coordinator.route, .firstRunExplanation)
        XCTAssertEqual(model.continueButtonTitle, "Continue")
    }
}
