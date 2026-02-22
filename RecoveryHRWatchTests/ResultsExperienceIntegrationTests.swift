import XCTest
@testable import RecoveryHRWatch

final class ResultsExperienceIntegrationTests: XCTestCase {
    func testValidSessionRendersExpectedResultsRouteAndFormatterOutput() {
        let fixture = MetricFixtureCatalog.validSession()
        let metricOutput = SessionMetricEngine().compute(samples: fixture.samples, context: fixture.context)
        let completedAt = Date(timeIntervalSince1970: 80_000)
        let coordinator = AppCoordinator()
        let route = ResultsRoute()
        let formatter = ResultsViewFormatter()

        let viewModel = route.start(output: metricOutput, completedAt: completedAt, coordinator: coordinator)
        guard case .results(let payload) = coordinator.route else {
            XCTFail("Expected coordinator route to carry results payload")
            return
        }

        let formatted = formatter.format(payload: payload)
        XCTAssertEqual(viewModel.metricRows.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        XCTAssertEqual(formatted.statusText, "Complete")
        XCTAssertEqual(formatted.timestamp, completedAt)
        XCTAssertEqual(formatted.metricRows.map(\.value), ["64", "110", "95", "82"])
    }

    func testInvalidSessionRendersLowDataStatusAndPlaceholders() {
        let fixture = MetricFixtureCatalog.noisySession()
        let metricOutput = SessionMetricEngine().compute(samples: fixture.samples, context: fixture.context)
        let completedAt = Date(timeIntervalSince1970: 90_000)
        let coordinator = AppCoordinator()
        let route = ResultsRoute()
        let formatter = ResultsViewFormatter()

        _ = route.start(output: metricOutput, completedAt: completedAt, coordinator: coordinator)
        guard case .results(let payload) = coordinator.route else {
            XCTFail("Expected coordinator route to carry results payload")
            return
        }

        let formatted = formatter.format(payload: payload)
        XCTAssertEqual(payload.status, .lowData)
        XCTAssertEqual(formatted.statusText, "Low Data")
        XCTAssertEqual(payload.hr1?.valueText, "--")
        XCTAssertEqual(payload.hr1?.invalidReason, .excessiveNoisySamples)
        XCTAssertEqual(payload.hr2?.valueText, "110")
        XCTAssertEqual(payload.hr3?.valueText, "95")
        XCTAssertEqual(payload.hr4?.valueText, "84")
    }

    func testFormatterProducesStableUtcTimestampText() {
        let payload = SessionResultPayload(
            timestamp: Date(timeIntervalSince1970: 0),
            status: .complete,
            metrics: [
                ResultMetricValue(label: "HR 1", valueText: "60", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 2", valueText: "100", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 3", valueText: "80", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 4", valueText: "70", isValid: true, invalidReason: nil)
            ]
        )

        let timestampText = ResultsViewFormatter().formatTimestamp(payload.timestamp)

        XCTAssertEqual(timestampText, "1970-01-01 00:00:00 UTC")
    }

    func testPersistedResultCanBeReopenedThroughHistoryDetailRoute() {
        let fixture = MetricFixtureCatalog.validSession()
        let output = SessionMetricEngine().compute(samples: fixture.samples, context: fixture.context)
        let payload = SessionResultMapper().map(
            output: output,
            timestamp: Date(timeIntervalSince1970: 95_000)
        )

        let repository = SessionHistoryRepository(store: InMemorySessionHistoryStore())
        let saved = repository.save(payload: payload)
        let detail = HistoryDetailRoute(repository: repository).open(
            selection: SessionHistorySelection(entryID: saved.id)
        )

        XCTAssertFalse(detail.isMissing)
        XCTAssertEqual(detail.title, "Session Results")
        XCTAssertEqual(detail.statusText, "Complete")
        XCTAssertEqual(detail.metricRows.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        XCTAssertEqual(detail.metricRows.map(\.value), ["64", "110", "95", "82"])
    }

    func testResultsAndHistoryFlowRemainUsableAfterFirstRunExplanationAcknowledge() {
        let onboardingStore = InMemoryFirstRunExperienceStore()
        let homeCoordinator = AppCoordinator()
        let home = HomeView()

        _ = home.startTapped(using: homeCoordinator, firstRunStore: onboardingStore)
        FirstRunExplanationRoute().continueToGuidedSession(
            coordinator: homeCoordinator,
            firstRunStore: onboardingStore
        )

        let fixture = MetricFixtureCatalog.validSession()
        let output = SessionMetricEngine().compute(samples: fixture.samples, context: fixture.context)
        let resultCoordinator = AppCoordinator()
        let payload = SessionResultMapper().map(output: output, timestamp: Date(timeIntervalSince1970: 96_000))
        let repository = SessionHistoryRepository(store: InMemorySessionHistoryStore())
        let saved = repository.save(payload: payload)

        _ = ResultsRoute().start(output: output, completedAt: payload.timestamp, coordinator: resultCoordinator)
        let detail = HistoryDetailRoute(repository: repository).open(
            selection: SessionHistorySelection(entryID: saved.id)
        )

        XCTAssertTrue(onboardingStore.hasSeenFirstRunExplanation())
        guard case .results = resultCoordinator.route else {
            return XCTFail("Expected results route after completion")
        }
        XCTAssertFalse(detail.isMissing)
        XCTAssertEqual(detail.statusText, "Complete")
        XCTAssertEqual(detail.metricRows.count, 4)
    }
}
