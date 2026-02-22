import XCTest
@testable import RecoveryHRWatch

final class MetricWindowTests: XCTestCase {
    func testWindowContainsInclusiveBoundaries() {
        let start = Date(timeIntervalSince1970: 100)
        let end = Date(timeIntervalSince1970: 200)
        let window = MetricWindow(type: .hr1Average, start: start, end: end)

        XCTAssertTrue(window.contains(start))
        XCTAssertTrue(window.contains(end))
        XCTAssertFalse(window.contains(Date(timeIntervalSince1970: 99)))
    }

    func testTimelineFiltersSamplesByWindow() {
        let samples = [
            HRSample(bpm: 80, timestamp: Date(timeIntervalSince1970: 10)),
            HRSample(bpm: 90, timestamp: Date(timeIntervalSince1970: 20)),
            HRSample(bpm: 100, timestamp: Date(timeIntervalSince1970: 30))
        ]
        let timeline = MetricSampleTimeline(samples: samples)
        let window = MetricWindow(type: .hr2Rise, start: Date(timeIntervalSince1970: 15), end: Date(timeIntervalSince1970: 30))

        let filtered = timeline.samples(in: window)
        XCTAssertEqual(filtered.map(\.bpm), [90, 100])
    }

    func testSessionMetricContextBuildsAllWindows() {
        let context = SessionMetricContext.from(
            hr1Start: Date(timeIntervalSince1970: 0),
            hr1End: Date(timeIntervalSince1970: 10),
            hr2Start: Date(timeIntervalSince1970: 11),
            hr2End: Date(timeIntervalSince1970: 20),
            hr3Start: Date(timeIntervalSince1970: 21),
            hr3End: Date(timeIntervalSince1970: 30),
            hr4Start: Date(timeIntervalSince1970: 31),
            hr4End: Date(timeIntervalSince1970: 40)
        )

        XCTAssertNotNil(context.window(for: .hr1Average))
        XCTAssertNotNil(context.window(for: .hr2Rise))
        XCTAssertNotNil(context.window(for: .hr3Recovery))
        XCTAssertNotNil(context.window(for: .hr4Average))
    }
}
