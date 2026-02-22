import XCTest
@testable import RecoveryHRWatch

final class FirstRunExplanationRouteTests: XCTestCase {
    func testStartRoutesToFirstRunExplanationAndRendersPlainLanguageModel() {
        let coordinator = AppCoordinator()
        let route = FirstRunExplanationRoute()

        let model = route.start(coordinator: coordinator)

        XCTAssertEqual(coordinator.route, .firstRunExplanation)
        XCTAssertEqual(model.title, "Before You Start")
        XCTAssertEqual(model.continueButtonTitle, "Continue")
        XCTAssertEqual(model.steps.count, 4)
        XCTAssertTrue(model.intro.contains("HR 1-4"))
        XCTAssertTrue(model.reminder.contains("watch snug"))
    }

    func testContinueToGuidedSessionMarksFirstRunExplanationSeen() {
        let coordinator = AppCoordinator(initialRoute: .firstRunExplanation)
        let store = InMemoryFirstRunExperienceStore()
        let route = FirstRunExplanationRoute()

        route.continueToGuidedSession(coordinator: coordinator, firstRunStore: store)

        XCTAssertTrue(store.hasSeenFirstRunExplanation())
        XCTAssertEqual(coordinator.route, .guidedSession)
    }

    func testHomeStartShowsExplanationOnlyForFirstRunThenStartsGuidedAfterAcknowledged() {
        let home = HomeView()
        let coordinator = AppCoordinator()
        let store = InMemoryFirstRunExperienceStore()

        let firstResult = home.startTapped(using: coordinator, firstRunStore: store)

        guard case .showedFirstRunExplanation(let model) = firstResult else {
            return XCTFail("Expected first-run explanation on first start")
        }
        XCTAssertEqual(model.title, "Before You Start")
        XCTAssertEqual(coordinator.route, .firstRunExplanation)

        FirstRunExplanationRoute().continueToGuidedSession(coordinator: coordinator, firstRunStore: store)

        let secondCoordinator = AppCoordinator()
        let secondResult = home.startTapped(using: secondCoordinator, firstRunStore: store)
        XCTAssertEqual(secondResult, .startedGuidedSession)
        XCTAssertEqual(secondCoordinator.route, .guidedSession)
    }
}
