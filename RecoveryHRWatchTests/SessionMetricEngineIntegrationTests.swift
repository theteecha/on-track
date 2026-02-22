import XCTest
@testable import RecoveryHRWatch

final class SessionMetricEngineIntegrationTests: XCTestCase {
    func testEngineComputesDeterministicHR1ToHR4ForValidFixture() {
        let fixture = MetricFixtureCatalog.validSession()
        let engine = SessionMetricEngine()

        let output = engine.compute(samples: fixture.samples, context: fixture.context)

        XCTAssertTrue(output.isValid)
        XCTAssertEqual(output.hr1.value, 64)
        XCTAssertEqual(output.hr2.value, 110)
        XCTAssertEqual(output.hr3.value, 95)
        XCTAssertEqual(output.hr4.value, 82)
        XCTAssertEqual(output.invalidReasons.count, 0)
    }

    func testEngineMarksSparseSessionInvalidWithExplicitReason() {
        let fixture = MetricFixtureCatalog.sparseSession()
        let engine = SessionMetricEngine()

        let output = engine.compute(samples: fixture.samples, context: fixture.context)

        XCTAssertFalse(output.isValid)
        XCTAssertEqual(output.hr1.invalidReason, .insufficientSamples)
        XCTAssertTrue(output.hr2.isValid)
        XCTAssertTrue(output.hr3.isValid)
        XCTAssertTrue(output.hr4.isValid)
    }

    func testEngineMarksNoisySessionInvalidWithExplicitReason() {
        let fixture = MetricFixtureCatalog.noisySession()
        let engine = SessionMetricEngine()

        let output = engine.compute(samples: fixture.samples, context: fixture.context)

        XCTAssertFalse(output.isValid)
        XCTAssertEqual(output.hr1.invalidReason, .excessiveNoisySamples)
        XCTAssertTrue(output.hr2.isValid)
        XCTAssertTrue(output.hr3.isValid)
        XCTAssertTrue(output.hr4.isValid)
    }

    func testEngineReturnsNoPostPeakSamplesWhenRecoveryDataMissing() {
        let fixture = MetricFixtureCatalog.noPostPeakSession()
        let engine = SessionMetricEngine()

        let output = engine.compute(samples: fixture.samples, context: fixture.context)

        XCTAssertFalse(output.isValid)
        XCTAssertEqual(output.hr2.value, 112)
        XCTAssertEqual(output.hr3.invalidReason, .noPostPeakSamples)
    }

    func testEngineOutputIsStableAcrossRepeatRuns() {
        let fixture = MetricFixtureCatalog.validSession()
        let engine = SessionMetricEngine()

        let first = engine.compute(samples: fixture.samples, context: fixture.context)
        let second = engine.compute(samples: fixture.samples, context: fixture.context)

        XCTAssertEqual(first, second)
    }

    func testPeakTroughCalculatorUsesFirstPeakWhenValuesTie() {
        let base = Date(timeIntervalSince1970: 5_000)
        let riseWindow = MetricWindow(
            type: .hr2Rise,
            start: base.addingTimeInterval(0),
            end: base.addingTimeInterval(40)
        )
        let recoveryWindow = MetricWindow(
            type: .hr3Recovery,
            start: base.addingTimeInterval(0),
            end: base.addingTimeInterval(80)
        )
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 95, timestamp: base.addingTimeInterval(10)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(20)),
            HRSample(bpm: 70, timestamp: base.addingTimeInterval(30)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(35)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(50))
        ])

        let result = PeakTroughMetricCalculator().compute(
            timeline: timeline,
            riseWindow: riseWindow,
            recoveryWindow: recoveryWindow
        )

        XCTAssertEqual(result.hr2.value, 110)
        XCTAssertEqual(result.hr2Timestamp, base.addingTimeInterval(20))
        XCTAssertEqual(result.hr3.value, 70)
    }
}
