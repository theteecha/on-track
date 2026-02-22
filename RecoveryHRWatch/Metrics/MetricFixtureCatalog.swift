import Foundation

public struct MetricFixture {
    public let samples: [HRSample]
    public let context: SessionMetricContext

    public init(samples: [HRSample], context: SessionMetricContext) {
        self.samples = samples
        self.context = context
    }
}

public enum MetricFixtureCatalog {
    public static func validSession() -> MetricFixture {
        let base = Date(timeIntervalSince1970: 1_000)
        let context = standardContext(base: base)

        let samples = [
            HRSample(bpm: 60, timestamp: base.addingTimeInterval(10)),
            HRSample(bpm: 64, timestamp: base.addingTimeInterval(40)),
            HRSample(bpm: 68, timestamp: base.addingTimeInterval(80)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(125)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(130)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(135)),
            HRSample(bpm: 108, timestamp: base.addingTimeInterval(170)),
            HRSample(bpm: 95, timestamp: base.addingTimeInterval(175)),
            HRSample(bpm: 97, timestamp: base.addingTimeInterval(180)),
            HRSample(bpm: 80, timestamp: base.addingTimeInterval(220)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(260))
        ]

        return MetricFixture(samples: samples, context: context)
    }

    public static func sparseSession() -> MetricFixture {
        let base = Date(timeIntervalSince1970: 2_000)
        let context = standardContext(base: base)

        let samples = [
            HRSample(bpm: 62, timestamp: base.addingTimeInterval(10)),
            HRSample(bpm: 66, timestamp: base.addingTimeInterval(80)),
            HRSample(bpm: 88, timestamp: base.addingTimeInterval(125)),
            HRSample(bpm: 104, timestamp: base.addingTimeInterval(130)),
            HRSample(bpm: 96, timestamp: base.addingTimeInterval(170)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(175)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(220)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 86, timestamp: base.addingTimeInterval(260))
        ]

        return MetricFixture(samples: samples, context: context)
    }

    public static func noisySession() -> MetricFixture {
        let base = Date(timeIntervalSince1970: 3_000)
        let context = standardContext(base: base)

        let samples = [
            HRSample(bpm: 60, timestamp: base.addingTimeInterval(10), quality: .noisy),
            HRSample(bpm: 64, timestamp: base.addingTimeInterval(40), quality: .noisy),
            HRSample(bpm: 68, timestamp: base.addingTimeInterval(80), quality: .normal),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(125)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(130)),
            HRSample(bpm: 105, timestamp: base.addingTimeInterval(135)),
            HRSample(bpm: 101, timestamp: base.addingTimeInterval(170)),
            HRSample(bpm: 95, timestamp: base.addingTimeInterval(175)),
            HRSample(bpm: 96, timestamp: base.addingTimeInterval(180)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(220)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 86, timestamp: base.addingTimeInterval(260))
        ]

        return MetricFixture(samples: samples, context: context)
    }

    public static func noPostPeakSession() -> MetricFixture {
        let base = Date(timeIntervalSince1970: 4_000)
        let context = standardContext(base: base)

        let samples = [
            HRSample(bpm: 60, timestamp: base.addingTimeInterval(10)),
            HRSample(bpm: 64, timestamp: base.addingTimeInterval(40)),
            HRSample(bpm: 68, timestamp: base.addingTimeInterval(80)),
            HRSample(bpm: 90, timestamp: base.addingTimeInterval(125)),
            HRSample(bpm: 112, timestamp: base.addingTimeInterval(130)),
            HRSample(bpm: 110, timestamp: base.addingTimeInterval(135)),
            HRSample(bpm: 82, timestamp: base.addingTimeInterval(220)),
            HRSample(bpm: 84, timestamp: base.addingTimeInterval(240)),
            HRSample(bpm: 86, timestamp: base.addingTimeInterval(260))
        ]

        return MetricFixture(samples: samples, context: context)
    }

    private static func standardContext(base: Date) -> SessionMetricContext {
        SessionMetricContext.from(
            hr1Start: base.addingTimeInterval(0),
            hr1End: base.addingTimeInterval(120),
            hr2Start: base.addingTimeInterval(121),
            hr2End: base.addingTimeInterval(165),
            hr3Start: base.addingTimeInterval(166),
            hr3End: base.addingTimeInterval(210),
            hr4Start: base.addingTimeInterval(211),
            hr4End: base.addingTimeInterval(270)
        )
    }
}
