import Foundation

public struct SessionResultPayload: Equatable {
    public let timestamp: Date
    public let status: SessionResultStatus
    public let metrics: [ResultMetricValue]

    public init(
        timestamp: Date,
        status: SessionResultStatus,
        metrics: [ResultMetricValue]
    ) {
        self.timestamp = timestamp
        self.status = status
        self.metrics = metrics
    }

    public var hr1: ResultMetricValue? {
        metric(label: "HR 1")
    }

    public var hr2: ResultMetricValue? {
        metric(label: "HR 2")
    }

    public var hr3: ResultMetricValue? {
        metric(label: "HR 3")
    }

    public var hr4: ResultMetricValue? {
        metric(label: "HR 4")
    }

    public var invalidReasons: [MetricInvalidReason] {
        metrics.compactMap(\.invalidReason)
    }

    private func metric(label: String) -> ResultMetricValue? {
        metrics.first { $0.label == label }
    }
}
