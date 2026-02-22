import Foundation

public struct AverageMetricCalculator {
    private let policy: MetricValidationPolicy

    public init(policy: MetricValidationPolicy = MetricValidationPolicy()) {
        self.policy = policy
    }

    public func computeAverage(
        timeline: MetricSampleTimeline,
        window: MetricWindow
    ) -> MetricComputationResult {
        let samples = timeline.samples(in: window)

        if let reason = policy.validate(samples) {
            return .invalid(reason)
        }

        let values = samples.map { Double($0.bpm) }
        guard !values.isEmpty else {
            return .invalid(.missingWindow)
        }

        let average = values.reduce(0, +) / Double(values.count)
        return .valid(average)
    }
}
