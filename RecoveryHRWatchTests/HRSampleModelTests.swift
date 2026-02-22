import XCTest
@testable import RecoveryHRWatch

final class HRSampleModelTests: XCTestCase {
    func testSampleCarriesTimestampAndBpm() {
        let now = Date(timeIntervalSince1970: 1_700_000_000)
        let sample = HRSample(bpm: 122, timestamp: now)

        XCTAssertEqual(sample.bpm, 122)
        XCTAssertEqual(sample.timestamp, now)
        XCTAssertEqual(sample.quality, .normal)
    }

    func testSampleQualityStatesAreRepresentable() {
        let now = Date()
        let missing = HRSample(bpm: 0, timestamp: now, quality: .missing)
        let noisy = HRSample(bpm: 180, timestamp: now, quality: .noisy)

        XCTAssertEqual(missing.quality, .missing)
        XCTAssertEqual(noisy.quality, .noisy)
        XCTAssertFalse(missing.isValidBPM)
    }

    func testStreamEventsCarrySamplePayloads() {
        let sample = HRSample(bpm: 95, timestamp: Date())
        let event = HRStreamEvent.sampleReceived(sample)

        switch event {
        case .sampleReceived(let payload):
            XCTAssertEqual(payload.bpm, 95)
            XCTAssertEqual(payload.quality, .normal)
        default:
            XCTFail("Expected sampleReceived event")
        }
    }
}
