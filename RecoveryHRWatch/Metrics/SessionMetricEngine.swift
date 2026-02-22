import Foundation

public struct SessionMetricEngine {
    private let averageCalculator: AverageMetricCalculator
    private let peakTroughCalculator: PeakTroughMetricCalculator

    public init(
        averageCalculator: AverageMetricCalculator = AverageMetricCalculator(),
        peakTroughCalculator: PeakTroughMetricCalculator = PeakTroughMetricCalculator()
    ) {
        self.averageCalculator = averageCalculator
        self.peakTroughCalculator = peakTroughCalculator
    }

    public func compute(
        samples: [HRSample],
        context: SessionMetricContext
    ) -> SessionMetricOutput {
        let timeline = MetricSampleTimeline(samples: samples)

        let hr1 = computeAverageForWindow(type: .hr1Average, timeline: timeline, context: context)
        let hr4 = computeAverageForWindow(type: .hr4Average, timeline: timeline, context: context)

        guard
            let riseWindow = context.window(for: .hr2Rise),
            let recoveryWindow = context.window(for: .hr3Recovery)
        else {
            return SessionMetricOutput(
                hr1: hr1,
                hr2: .invalid(.missingWindow),
                hr3: .invalid(.missingWindow),
                hr4: hr4
            )
        }

        let peakTrough = peakTroughCalculator.compute(
            timeline: timeline,
            riseWindow: riseWindow,
            recoveryWindow: recoveryWindow
        )

        return SessionMetricOutput(
            hr1: hr1,
            hr2: peakTrough.hr2,
            hr3: peakTrough.hr3,
            hr4: hr4
        )
    }

    private func computeAverageForWindow(
        type: MetricWindowType,
        timeline: MetricSampleTimeline,
        context: SessionMetricContext
    ) -> MetricComputationResult {
        guard let window = context.window(for: type) else {
            return .invalid(.missingWindow)
        }
        return averageCalculator.computeAverage(timeline: timeline, window: window)
    }
}
