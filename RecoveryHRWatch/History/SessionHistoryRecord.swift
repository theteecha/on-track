import Foundation

public struct SessionHistoryRecord: Equatable {
    public let id: String
    public let timestamp: Date
    public let status: SessionResultStatus
    public let metrics: [ResultMetricValue]

    public init(
        id: String,
        timestamp: Date,
        status: SessionResultStatus,
        metrics: [ResultMetricValue]
    ) {
        self.id = id
        self.timestamp = timestamp
        self.status = status
        self.metrics = metrics
    }

    public var payload: SessionResultPayload {
        SessionResultPayload(timestamp: timestamp, status: status, metrics: metrics)
    }
}
