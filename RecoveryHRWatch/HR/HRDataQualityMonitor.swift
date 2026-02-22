import Foundation

public struct HRDataQualityMetrics: Equatable {
    public let missingCount: Int
    public let noisyCount: Int
    public let staleCount: Int

    public init(missingCount: Int, noisyCount: Int, staleCount: Int) {
        self.missingCount = missingCount
        self.noisyCount = noisyCount
        self.staleCount = staleCount
    }
}

public final class HRDataQualityMonitor {
    private var missingCount = 0
    private var noisyCount = 0
    private var staleCount = 0
    private var lastTimestamp: Date?

    public init() {}

    public func observe(sample: HRSample, expectedInterval: TimeInterval = 1.0) {
        if sample.quality == .missing { missingCount += 1 }
        if sample.quality == .noisy { noisyCount += 1 }

        if let last = lastTimestamp {
            let delta = sample.timestamp.timeIntervalSince(last)
            if delta > expectedInterval * 2 {
                staleCount += 1
            }
        }
        lastTimestamp = sample.timestamp
    }

    public func recordGapDetected() {
        missingCount += 1
    }

    public func metrics() -> HRDataQualityMetrics {
        HRDataQualityMetrics(missingCount: missingCount, noisyCount: noisyCount, staleCount: staleCount)
    }
}
