import XCTest
@testable import RecoveryHRWatch

final class ResultsRouteTests: XCTestCase {
    func testStartRoutesCoordinatorToResultsWithPayload() {
        let coordinator = AppCoordinator()
        let route = ResultsRoute()
        let timestamp = Date(timeIntervalSince1970: 50_000)
        let output = SessionMetricOutput(
            hr1: .valid(64),
            hr2: .valid(110),
            hr3: .valid(95),
            hr4: .valid(82)
        )

        _ = route.start(output: output, completedAt: timestamp, coordinator: coordinator)

        guard case .results(let payload) = coordinator.route else {
            XCTFail("Expected coordinator to route to results payload")
            return
        }

        XCTAssertEqual(payload.timestamp, timestamp)
        XCTAssertEqual(payload.status, .complete)
        XCTAssertEqual(payload.metrics.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
    }

    func testStartReturnsResultsViewModelWithOrderedRows() {
        let coordinator = AppCoordinator()
        let route = ResultsRoute()
        let output = SessionMetricOutput(
            hr1: .valid(63.5),
            hr2: .valid(111),
            hr3: .invalid(.noPostPeakSamples),
            hr4: .valid(81)
        )

        let model = route.start(
            output: output,
            completedAt: Date(timeIntervalSince1970: 60_000),
            coordinator: coordinator
        )

        XCTAssertEqual(model.title, "Session Results")
        XCTAssertEqual(model.statusText, "Low Data")
        XCTAssertEqual(model.metricRows.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        XCTAssertEqual(model.metricRows.map(\.value), ["63.5", "111", "--", "81"])
    }

    func testGuidedRouteCompletionHandsOffToResultsRoute() {
        let guidedRoute = GuidedSessionRoute()
        let coordinator = AppCoordinator()
        let output = SessionMetricOutput(
            hr1: .valid(70),
            hr2: .valid(109),
            hr3: .valid(94),
            hr4: .valid(83)
        )

        let model = guidedRoute.completeSession(
            output: output,
            completedAt: Date(timeIntervalSince1970: 70_000),
            coordinator: coordinator
        )

        XCTAssertEqual(model.statusText, "Complete")
        guard case .results = coordinator.route else {
            XCTFail("Expected guided completion to route to results")
            return
        }
    }
}
