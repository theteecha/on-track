import Foundation

public struct PeakTroughMetricResult: Equatable {
    public let hr2: MetricComputationResult
    public let hr2Timestamp: Date?
    public let hr3: MetricComputationResult
    public let hr3Timestamp: Date?

    public init(
        hr2: MetricComputationResult,
        hr2Timestamp: Date?,
        hr3: MetricComputationResult,
        hr3Timestamp: Date?
    ) {
        self.hr2 = hr2
        self.hr2Timestamp = hr2Timestamp
        self.hr3 = hr3
        self.hr3Timestamp = hr3Timestamp
    }
}

public struct PeakTroughMetricCalculator {
    public init() {}

    public func compute(
        timeline: MetricSampleTimeline,
        riseWindow: MetricWindow,
        recoveryWindow: MetricWindow
    ) -> PeakTroughMetricResult {
        let riseSamples = timeline
            .samples(in: riseWindow)
            .filter { $0.isValidBPM && $0.quality != .missing }

        guard !riseSamples.isEmpty else {
            return PeakTroughMetricResult(
                hr2: .invalid(.noPeakInRiseWindow),
                hr2Timestamp: nil,
                hr3: .invalid(.noPeakInRiseWindow),
                hr3Timestamp: nil
            )
        }

        let peakBPM = riseSamples.map(\.bpm).max() ?? 0
        let peakSample = riseSamples.first { $0.bpm == peakBPM }

        guard let peak = peakSample else {
            return PeakTroughMetricResult(
                hr2: .invalid(.noPeakInRiseWindow),
                hr2Timestamp: nil,
                hr3: .invalid(.noPeakInRiseWindow),
                hr3Timestamp: nil
            )
        }

        let recoverySamples = timeline
            .samples(after: peak.timestamp, in: recoveryWindow)
            .filter { $0.isValidBPM && $0.quality != .missing }

        guard !recoverySamples.isEmpty else {
            return PeakTroughMetricResult(
                hr2: .valid(Double(peak.bpm)),
                hr2Timestamp: peak.timestamp,
                hr3: .invalid(.noPostPeakSamples),
                hr3Timestamp: nil
            )
        }

        let troughBPM = recoverySamples.map(\.bpm).min() ?? 0
        let troughSample = recoverySamples.first { $0.bpm == troughBPM }

        return PeakTroughMetricResult(
            hr2: .valid(Double(peak.bpm)),
            hr2Timestamp: peak.timestamp,
            hr3: .valid(Double(troughBPM)),
            hr3Timestamp: troughSample?.timestamp
        )
    }
}
