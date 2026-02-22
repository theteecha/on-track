import XCTest
@testable import RecoveryHRWatch

final class SessionHistoryStoreTests: XCTestCase {
    func testRepositoryRoundtripPreservesTimestampStatusAndMetrics() {
        let store = InMemorySessionHistoryStore()
        let repository = SessionHistoryRepository(
            store: store,
            idFactory: { "entry-001" }
        )
        let payload = SessionResultPayload(
            timestamp: Date(timeIntervalSince1970: 1_000),
            status: .complete,
            metrics: [
                ResultMetricValue(label: "HR 1", valueText: "60", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 2", valueText: "102", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 3", valueText: "84", isValid: true, invalidReason: nil),
                ResultMetricValue(label: "HR 4", valueText: "72", isValid: true, invalidReason: nil)
            ]
        )

        let saved = repository.save(payload: payload)
        let loaded = repository.loadHistory()

        XCTAssertEqual(saved.id, "entry-001")
        XCTAssertEqual(loaded.count, 1)
        XCTAssertEqual(loaded.first?.timestamp, payload.timestamp)
        XCTAssertEqual(loaded.first?.status, .complete)
        XCTAssertEqual(loaded.first?.metrics, payload.metrics)
    }

    func testRepositoryReturnsNewestFirstOrdering() {
        let store = InMemorySessionHistoryStore()
        var ids = ["entry-001", "entry-002", "entry-003"].makeIterator()
        let repository = SessionHistoryRepository(
            store: store,
            idFactory: { ids.next() ?? UUID().uuidString }
        )

        _ = repository.save(payload: makePayload(timestamp: 1_000, status: .complete))
        _ = repository.save(payload: makePayload(timestamp: 2_000, status: .lowData))
        _ = repository.save(payload: makePayload(timestamp: 3_000, status: .complete))

        let loaded = repository.loadHistory()

        XCTAssertEqual(loaded.map(\.id), ["entry-003", "entry-002", "entry-001"])
        XCTAssertEqual(loaded.map(\.timestamp.timeIntervalSince1970), [3_000, 2_000, 1_000])
    }

    func testRepositoryCanResolveStoredEntryByIdentifier() {
        let store = InMemorySessionHistoryStore()
        let repository = SessionHistoryRepository(
            store: store,
            idFactory: { "entry-lookup" }
        )

        _ = repository.save(payload: makePayload(timestamp: 4_000, status: .lowData))
        let loaded = repository.loadEntry(id: "entry-lookup")

        XCTAssertNotNil(loaded)
        XCTAssertEqual(loaded?.status, .lowData)
        XCTAssertEqual(loaded?.metrics.first?.label, "HR 1")
    }

    private func makePayload(timestamp: TimeInterval, status: SessionResultStatus) -> SessionResultPayload {
        SessionResultPayload(
            timestamp: Date(timeIntervalSince1970: timestamp),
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
