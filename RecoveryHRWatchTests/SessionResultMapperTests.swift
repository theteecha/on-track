import XCTest
@testable import RecoveryHRWatch

final class SessionResultMapperTests: XCTestCase {
    func testMapperProducesOrderedHRLabelsAndValidValues() {
        let timestamp = Date(timeIntervalSince1970: 10_000)
        let output = SessionMetricOutput(
            hr1: .valid(64),
            hr2: .valid(110),
            hr3: .valid(95),
            hr4: .valid(82)
        )

        let payload = SessionResultMapper().map(output: output, timestamp: timestamp)

        XCTAssertEqual(payload.status, .complete)
        XCTAssertEqual(payload.metrics.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        XCTAssertEqual(payload.metrics.map(\.valueText), ["64", "110", "95", "82"])
        XCTAssertTrue(payload.metrics.allSatisfy(\.isValid))
    }

    func testMapperPreservesTimestamp() {
        let timestamp = Date(timeIntervalSince1970: 20_000)
        let output = SessionMetricOutput(
            hr1: .valid(70),
            hr2: .valid(105),
            hr3: .valid(88),
            hr4: .valid(80)
        )

        let payload = SessionResultMapper().map(output: output, timestamp: timestamp)

        XCTAssertEqual(payload.timestamp, timestamp)
    }

    func testMapperUsesPlaceholderForInvalidMetricsAndLowDataStatus() {
        let timestamp = Date(timeIntervalSince1970: 30_000)
        let output = SessionMetricOutput(
            hr1: .invalid(.insufficientSamples),
            hr2: .valid(112),
            hr3: .invalid(.noPostPeakSamples),
            hr4: .valid(81)
        )

        let payload = SessionResultMapper().map(output: output, timestamp: timestamp)

        XCTAssertEqual(payload.status, .lowData)
        XCTAssertEqual(payload.hr1?.valueText, "--")
        XCTAssertEqual(payload.hr1?.invalidReason, .insufficientSamples)
        XCTAssertEqual(payload.hr2?.valueText, "112")
        XCTAssertEqual(payload.hr3?.valueText, "--")
        XCTAssertEqual(payload.hr3?.invalidReason, .noPostPeakSamples)
        XCTAssertEqual(payload.hr4?.valueText, "81")
        XCTAssertEqual(payload.invalidReasons, [.insufficientSamples, .noPostPeakSamples])
    }

    func testMapperFormatsFractionalValuesToSingleDecimal() {
        let output = SessionMetricOutput(
            hr1: .valid(63.5),
            hr2: .valid(110),
            hr3: .valid(94.25),
            hr4: .valid(81)
        )

        let payload = SessionResultMapper().map(output: output, timestamp: Date(timeIntervalSince1970: 0))

        XCTAssertEqual(payload.hr1?.valueText, "63.5")
        XCTAssertEqual(payload.hr3?.valueText, "94.2")
    }
}
