import XCTest
@testable import RecoveryHRWatch

final class HistoryListRouteTests: XCTestCase {
    func testStartRoutesToHistoryListAndRendersEntries() {
        let repository = makeRepository(records: [
            makeRecord(id: "entry-002", ts: 2_000, status: .lowData),
            makeRecord(id: "entry-001", ts: 1_000, status: .complete)
        ])
        let coordinator = AppCoordinator()
        let route = HistoryListRoute(repository: repository)

        let model = route.start(coordinator: coordinator)

        XCTAssertEqual(coordinator.route, .historyList)
        XCTAssertEqual(model.title, "History")
        XCTAssertEqual(model.entries.map(\.id), ["entry-002", "entry-001"])
        XCTAssertEqual(model.entries.map(\.statusLabel), ["Low Data", "Complete"])
    }

    func testRenderIncludesDeterministicTimestampText() {
        let repository = makeRepository(records: [
            makeRecord(id: "entry-utc", ts: 0, status: .complete)
        ])
        let route = HistoryListRoute(repository: repository)

        let model = route.render()

        XCTAssertEqual(model.entries.count, 1)
        XCTAssertEqual(model.entries.first?.timestampText, "1970-01-01 00:00:00 UTC")
    }

    func testRenderPreservesNewestFirstOrdering() {
        let repository = makeRepository(records: [
            makeRecord(id: "entry-003", ts: 3_000, status: .complete),
            makeRecord(id: "entry-002", ts: 2_000, status: .lowData),
            makeRecord(id: "entry-001", ts: 1_000, status: .complete)
        ])
        let route = HistoryListRoute(repository: repository)

        let entries = route.render().entries

        XCTAssertEqual(entries.map(\.id), ["entry-003", "entry-002", "entry-001"])
        XCTAssertEqual(entries.map(\.timestamp.timeIntervalSince1970), [3_000, 2_000, 1_000])
    }

    private func makeRepository(records: [SessionHistoryRecord]) -> SessionHistoryRepository {
        SessionHistoryRepository(store: InMemorySessionHistoryStore(records: records))
    }

    private func makeRecord(id: String, ts: TimeInterval, status: SessionResultStatus) -> SessionHistoryRecord {
        SessionHistoryRecord(
            id: id,
            timestamp: Date(timeIntervalSince1970: ts),
            status: status,
            metrics: [
                ResultMetricValue(label: "HR 1", valueText: "60", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 2", valueText: "100", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 3", valueText: "80", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 4", valueText: status == .complete ? "70" : "--", isValid: status == .complete, invalidReason: status == .complete ? nil : .insufficientSamples)
            ]
        )
    }
}
