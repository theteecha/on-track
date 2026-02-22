import Foundation

public struct HistoryDetailViewModel: Equatable {
    public let title: String
    public let statusText: String
    public let timestamp: Date
    public let metricRows: [ResultMetricRowViewModel]
    public let isMissing: Bool

    public init(
        title: String,
        statusText: String,
        timestamp: Date,
        metricRows: [ResultMetricRowViewModel],
        isMissing: Bool
    ) {
        self.title = title
        self.statusText = statusText
        self.timestamp = timestamp
        self.metricRows = metricRows
        self.isMissing = isMissing
    }

    public static func missing() -> HistoryDetailViewModel {
        HistoryDetailViewModel(
            title: "History Entry Missing",
            statusText: "Not Found",
            timestamp: Date(timeIntervalSince1970: 0),
            metricRows: [],
            isMissing: true
        )
    }
}

public struct HistoryDetailView {
    public let record: SessionHistoryRecord

    public init(record: SessionHistoryRecord) {
        self.record = record
    }

    public func render() -> HistoryDetailViewModel {
        let resultsModel = ResultsView(payload: record.payload).render()
        return HistoryDetailViewModel(
            title: resultsModel.title,
            statusText: resultsModel.statusText,
            timestamp: resultsModel.timestamp,
            metricRows: resultsModel.metricRows,
            isMissing: false
        )
    }
}
