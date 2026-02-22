import Foundation

public struct ResultMetricRowViewModel: Equatable {
    public let label: String
    public let value: String
    public let isValid: Bool

    public init(label: String, value: String, isValid: Bool) {
        self.label = label
        self.value = value
        self.isValid = isValid
    }
}

public struct ResultsViewModel: Equatable {
    public let title: String
    public let statusText: String
    public let timestamp: Date
    public let metricRows: [ResultMetricRowViewModel]

    public init(
        title: String,
        statusText: String,
        timestamp: Date,
        metricRows: [ResultMetricRowViewModel]
    ) {
        self.title = title
        self.statusText = statusText
        self.timestamp = timestamp
        self.metricRows = metricRows
    }
}

public struct ResultsView {
    public let payload: SessionResultPayload

    public init(payload: SessionResultPayload) {
        self.payload = payload
    }

    public func render() -> ResultsViewModel {
        ResultsViewModel(
            title: "Session Results",
            statusText: statusText(for: payload.status),
            timestamp: payload.timestamp,
            metricRows: payload.metrics.map {
                ResultMetricRowViewModel(label: $0.label, value: $0.valueText, isValid: $0.isValid)
            }
        )
    }

    private func statusText(for status: SessionResultStatus) -> String {
        switch status {
        case .complete:
            return "Complete"
        case .lowData:
            return "Low Data"
        }
    }
}
