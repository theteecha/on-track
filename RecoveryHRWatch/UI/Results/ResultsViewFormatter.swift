import Foundation

public struct ResultsViewFormatter {
    public init() {}

    public func format(payload: SessionResultPayload) -> ResultsViewModel {
        ResultsViewModel(
            title: "Session Results",
            statusText: SessionResultStatusMessage.text(for: payload.status),
            timestamp: payload.timestamp,
            timestampText: formatTimestamp(payload.timestamp),
            metricRows: payload.metrics.map {
                ResultMetricRowViewModel(label: $0.label, value: $0.valueText, isValid: $0.isValid)
            }
        )
    }

    public func formatTimestamp(_ timestamp: Date) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss 'UTC'"
        return formatter.string(from: timestamp)
    }
}
