import Foundation

public struct MetricComputationResult: Equatable {
    public let value: Double?
    public let invalidReason: MetricInvalidReason?

    public init(value: Double?, invalidReason: MetricInvalidReason?) {
        self.value = value
        self.invalidReason = invalidReason
    }

    public var isValid: Bool {
        value != nil && invalidReason == nil
    }

    public static func valid(_ value: Double) -> MetricComputationResult {
        MetricComputationResult(value: value, invalidReason: nil)
    }

    public static func invalid(_ reason: MetricInvalidReason) -> MetricComputationResult {
        MetricComputationResult(value: nil, invalidReason: reason)
    }
}
