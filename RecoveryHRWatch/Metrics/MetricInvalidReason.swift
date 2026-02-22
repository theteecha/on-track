import Foundation

public enum MetricInvalidReason: Equatable {
    case insufficientSamples
    case excessiveNoisySamples
    case missingWindow
    case noPeakInRiseWindow
    case noPostPeakSamples
}
