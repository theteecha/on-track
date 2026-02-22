import Foundation

public struct MetricValidationPolicy {
    public let minimumSampleCount: Int
    public let maximumNoisyRatio: Double

    public init(minimumSampleCount: Int = 3, maximumNoisyRatio: Double = 0.4) {
        self.minimumSampleCount = minimumSampleCount
        self.maximumNoisyRatio = maximumNoisyRatio
    }

    public func validate(_ samples: [HRSample]) -> MetricInvalidReason? {
        guard !samples.isEmpty else { return .missingWindow }
        guard samples.count >= minimumSampleCount else { return .insufficientSamples }

        let noisy = samples.filter { $0.quality == .noisy }.count
        let noisyRatio = Double(noisy) / Double(samples.count)
        if noisyRatio > maximumNoisyRatio {
            return .excessiveNoisySamples
        }

        return nil
    }
}
