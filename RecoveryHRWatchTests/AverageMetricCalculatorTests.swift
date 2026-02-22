import XCTest
@testable import RecoveryHRWatch

final class AverageMetricCalculatorTests: XCTestCase {
    func testAverageCalculatorComputesWindowAverageForValidSamples() {
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 80, timestamp: Date(timeIntervalSince1970: 10)),
            HRSample(bpm: 100, timestamp: Date(timeIntervalSince1970: 11)),
            HRSample(bpm: 120, timestamp: Date(timeIntervalSince1970: 12))
        ])
        let window = MetricWindow(type: .hr1Average, start: Date(timeIntervalSince1970: 10), end: Date(timeIntervalSince1970: 12))

        let result = AverageMetricCalculator().computeAverage(timeline: timeline, window: window)

        XCTAssertTrue(result.isValid)
        XCTAssertEqual(result.value, 100)
    }

    func testAverageCalculatorReturnsInsufficientSamples() {
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 90, timestamp: Date(timeIntervalSince1970: 10)),
            HRSample(bpm: 95, timestamp: Date(timeIntervalSince1970: 11))
        ])
        let window = MetricWindow(type: .hr4Average, start: Date(timeIntervalSince1970: 10), end: Date(timeIntervalSince1970: 11))

        let result = AverageMetricCalculator().computeAverage(timeline: timeline, window: window)

        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.invalidReason, .insufficientSamples)
    }

    func testAverageCalculatorReturnsExcessiveNoisySamples() {
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 90, timestamp: Date(timeIntervalSince1970: 10), quality: .noisy),
            HRSample(bpm: 91, timestamp: Date(timeIntervalSince1970: 11), quality: .noisy),
            HRSample(bpm: 92, timestamp: Date(timeIntervalSince1970: 12), quality: .normal)
        ])
        let window = MetricWindow(type: .hr1Average, start: Date(timeIntervalSince1970: 10), end: Date(timeIntervalSince1970: 12))

        let result = AverageMetricCalculator().computeAverage(timeline: timeline, window: window)

        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.invalidReason, .excessiveNoisySamples)
    }

    func testAverageCalculatorUsesInclusiveWindowBoundaries() {
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 70, timestamp: Date(timeIntervalSince1970: 9)),
            HRSample(bpm: 80, timestamp: Date(timeIntervalSince1970: 10)),
            HRSample(bpm: 100, timestamp: Date(timeIntervalSince1970: 11)),
            HRSample(bpm: 120, timestamp: Date(timeIntervalSince1970: 12)),
            HRSample(bpm: 140, timestamp: Date(timeIntervalSince1970: 13))
        ])
        let window = MetricWindow(type: .hr1Average, start: Date(timeIntervalSince1970: 10), end: Date(timeIntervalSince1970: 12))

        let result = AverageMetricCalculator().computeAverage(timeline: timeline, window: window)

        XCTAssertTrue(result.isValid)
        XCTAssertEqual(result.value, 100)
    }
}
