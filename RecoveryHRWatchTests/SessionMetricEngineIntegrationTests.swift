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

    func testEngineIncludesWindowBoundarySamplesInHR1AndHR4Averages() {
        let base = Date(timeIntervalSince1970: 9_000)
        let context = SessionMetricContext.from(
            hr1Start: base.addingTimeInterval(0),
            hr1End: base.addingTimeInterval(120),
            hr2Start: base.addingTimeInterval(121),
            hr2End: base.addingTimeInterval(165),
            hr3Start: base.addingTimeInterval(166),
            hr3End: base.addingTimeInterval(210),
            hr4Start: base.addingTimeInterval(211),
            hr4End: base.addingTimeInterval(270)
        )
        let samples = [
            HRSample(bpm: 60, timestamp: base.addingTimeInterval(0)),
            HRSample(bpm: 63, timestamp: base.addingTimeInterval(60)),
            HRSample(bpm: 66, timestamp: base.addingTimeInterval(120)),
            HRSample(bpm: 100, timestamp: base.addingTimeInterval(130)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(180)),
            HRSample(bpm: 80, timestamp: base.addingTimeInterval(211)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(270))
        ]

        let output = SessionMetricEngine().compute(samples: samples, context: context)

        XCTAssertEqual(output.hr1.value, 63)
        XCTAssertEqual(output.hr4.value, 82)
        XCTAssertEqual(output.hr2.value, 100)
        XCTAssertEqual(output.hr3.value, 90)
    }

    func testEngineMarksMissingRiseAndRecoveryWindowsInvalid() {
        let base = Date(timeIntervalSince1970: 10_000)
        let context = SessionMetricContext(windows: [
            .hr1Average: MetricWindow(
                type: .hr1Average,
                start: base.addingTimeInterval(0),
                end: base.addingTimeInterval(120)
            ),
            .hr4Average: MetricWindow(
                type: .hr4Average,
                start: base.addingTimeInterval(211),
                end: base.addingTimeInterval(270)
            )
        ])
        let samples = [
            HRSample(bpm: 60, timestamp: base.addingTimeInterval(10)),
            HRSample(bpm: 63, timestamp: base.addingTimeInterval(60)),
            HRSample(bpm: 66, timestamp: base.addingTimeInterval(80)),
            HRSample(bpm: 80, timestamp: base.addingTimeInterval(220)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(260))
        ]

        let output = SessionMetricEngine().compute(samples: samples, context: context)

        XCTAssertEqual(output.hr1.value, 63)
        XCTAssertEqual(output.hr4.value, 82)
        XCTAssertEqual(output.hr2.invalidReason, MetricInvalidReason.missingWindow)
        XCTAssertEqual(output.hr3.invalidReason, MetricInvalidReason.missingWindow)
        XCTAssertFalse(output.isValid)
    }

    func testPeakTroughCalculatorUsesFirstPostPeakTroughWhenValuesTie() {
        let base = Date(timeIntervalSince1970: 11_000)
        let riseWindow = MetricWindow(type: .hr2Rise, start: base, end: base.addingTimeInterval(40))
        let recoveryWindow = MetricWindow(type: .hr3Recovery, start: base.addingTimeInterval(41), end: base.addingTimeInterval(100))
        let timeline = MetricSampleTimeline(samples: [
            HRSample(bpm: 98, timestamp: base.addingTimeInterval(5)),
            HRSample(bpm: 108, timestamp: base.addingTimeInterval(15)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(50)),
            HRSample(bpm: 88, timestamp: base.addingTimeInterval(60)),
            HRSample(bpm: 88, timestamp: base.addingTimeInterval(75)),
            HRSample(bpm: 92, timestamp: base.addingTimeInterval(90))
        ])

        let result = PeakTroughMetricCalculator().compute(
            timeline: timeline,
            riseWindow: riseWindow,
            recoveryWindow: recoveryWindow
        )

        XCTAssertEqual(result.hr2.value, 108)
        XCTAssertEqual(result.hr3.value, 88)
        XCTAssertEqual(result.hr3Timestamp, base.addingTimeInterval(60))
    }
}
