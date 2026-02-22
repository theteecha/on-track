import XCTest
@testable import RecoveryHRWatch

final class HistoryDetailRouteTests: XCTestCase {
    func testOpenRendersHistoryEntryWithResultsParityShape() {
        let record = makeRecord(
            id: "entry-123",
            timestamp: 5_000,
            status: .complete,
            hrValues: ["64", "108", "92", "80"]
        )
        let repository = SessionHistoryRepository(store: InMemorySessionHistoryStore(records: [record]))
        let route = HistoryDetailRoute(repository: repository)

        let model = route.open(selection: SessionHistorySelection(entryID: "entry-123"))

        XCTAssertFalse(model.isMissing)
        XCTAssertEqual(model.title, "Session Results")
        XCTAssertEqual(model.statusText, "Complete")
        XCTAssertEqual(model.metricRows.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        XCTAssertEqual(model.metricRows.map(\.value), ["64", "108", "92", "80"])
    }

    func testOpenReturnsMissingModelForUnknownEntry() {
        let repository = SessionHistoryRepository(store: InMemorySessionHistoryStore(records: []))
        let route = HistoryDetailRoute(repository: repository)

        let model = route.open(selection: SessionHistorySelection(entryID: "missing"))

        XCTAssertTrue(model.isMissing)
        XCTAssertEqual(model.title, "History Entry Missing")
        XCTAssertEqual(model.statusText, "Not Found")
        XCTAssertTrue(model.metricRows.isEmpty)
    }

    func testOpenPreservesLowDataStatusAndPlaceholderValues() {
        let record = makeRecord(
            id: "entry-low",
            timestamp: 6_000,
            status: .lowData,
            hrValues: ["--", "111", "95", "81"]
        )
        let repository = SessionHistoryRepository(store: InMemorySessionHistoryStore(records: [record]))
        let route = HistoryDetailRoute(repository: repository)

        let model = route.open(selection: SessionHistorySelection(entryID: "entry-low"))

        XCTAssertFalse(model.isMissing)
        XCTAssertEqual(model.statusText, "Low Data")
        XCTAssertEqual(model.metricRows.first?.value, "--")
    }

    private func makeRecord(
        id: String,
        timestamp: TimeInterval,
        status: SessionResultStatus,
        hrValues: [String]
    ) -> SessionHistoryRecord {
        SessionHistoryRecord(
            id: id,
            timestamp: Date(timeIntervalSince1970: timestamp),
            status: status,
            metrics: [
                ResultMetricValue(label: "HR 1", valueText: hrValues[0], isValid: hrValues[0] != "--", invalidReason: hrValues[0] == "--" ? .insufficientSamples : nil),
                ResultMetricValue(label: "HR 2", valueText: hrValues[1], isValid: hrValues[1] != "--", invalidReason: nil),
                ResultMetricValue(label: "HR 3", valueText: hrValues[2], isValid: hrValues[2] != "--", invalidReason: nil),
                ResultMetricValue(label: "HR 4", valueText: hrValues[3], isValid: hrValues[3] != "--", invalidReason: nil)
            ]
        )
    }
}
