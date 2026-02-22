import Foundation

public struct ResultMetricValue: Equatable {
    public let label: String
    public let valueText: String
    public let isValid: Bool
    public let invalidReason: MetricInvalidReason?

    public init(
        label: String,
        valueText: String,
        isValid: Bool,
        invalidReason: MetricInvalidReason?
    ) {
        self.label = label
        self.valueText = valueText
        self.isValid = isValid
        self.invalidReason = invalidReason
    }
}
