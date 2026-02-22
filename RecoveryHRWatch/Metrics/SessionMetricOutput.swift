import Foundation

public struct SessionMetricOutput: Equatable {
    public let hr1: MetricComputationResult
    public let hr2: MetricComputationResult
    public let hr3: MetricComputationResult
    public let hr4: MetricComputationResult

    public init(
        hr1: MetricComputationResult,
        hr2: MetricComputationResult,
        hr3: MetricComputationResult,
        hr4: MetricComputationResult
    ) {
        self.hr1 = hr1
        self.hr2 = hr2
        self.hr3 = hr3
        self.hr4 = hr4
    }

    public var isValid: Bool {
        hr1.isValid && hr2.isValid && hr3.isValid && hr4.isValid
    }

    public var invalidReasons: [MetricInvalidReason] {
        [hr1.invalidReason, hr2.invalidReason, hr3.invalidReason, hr4.invalidReason]
            .compactMap { $0 }
    }
}
