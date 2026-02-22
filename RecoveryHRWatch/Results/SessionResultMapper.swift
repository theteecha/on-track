import Foundation

public struct SessionResultMapper {
    public init() {}

    public func map(
        output: SessionMetricOutput,
        timestamp: Date
    ) -> SessionResultPayload {
        let metrics = [
            metricValue(label: "HR 1", result: output.hr1),
            metricValue(label: "HR 2", result: output.hr2),
            metricValue(label: "HR 3", result: output.hr3),
            metricValue(label: "HR 4", result: output.hr4)
        ]

        return SessionResultPayload(
            timestamp: timestamp,
            status: output.isValid ? .complete : .lowData,
            metrics: metrics
        )
    }

    private func metricValue(label: String, result: MetricComputationResult) -> ResultMetricValue {
        if let value = result.value {
            return ResultMetricValue(
                label: label,
                valueText: format(value),
                isValid: true,
                invalidReason: nil
            )
        }

        return ResultMetricValue(
            label: label,
            valueText: "--",
            isValid: false,
            invalidReason: result.invalidReason
        )
    }

    private func format(_ value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(Int(value))
        }
        return String(format: "%.1f", value)
    }
}
