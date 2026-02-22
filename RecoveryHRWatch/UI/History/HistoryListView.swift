import Foundation

public struct HistoryListEntryViewModel: Equatable {
    public let id: String
    public let timestamp: Date
    public let timestampText: String
    public let statusLabel: String

    public init(id: String, timestamp: Date, timestampText: String, statusLabel: String) {
        self.id = id
        self.timestamp = timestamp
        self.timestampText = timestampText
        self.statusLabel = statusLabel
    }
}

public struct HistoryListViewModel: Equatable {
    public let title: String
    public let entries: [HistoryListEntryViewModel]

    public init(title: String, entries: [HistoryListEntryViewModel]) {
        self.title = title
        self.entries = entries
    }
}

public struct HistoryListView {
    public let model: HistoryListViewModel

    public init(model: HistoryListViewModel) {
        self.model = model
    }
}
