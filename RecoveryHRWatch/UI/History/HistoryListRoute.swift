import Foundation

public struct HistoryListRoute {
    private let repository: SessionHistoryRepository
    private let formatter: ResultsViewFormatter

    public init(
        repository: SessionHistoryRepository,
        formatter: ResultsViewFormatter = ResultsViewFormatter()
    ) {
        self.repository = repository
        self.formatter = formatter
    }

    public func start(coordinator: AppCoordinator) -> HistoryListViewModel {
        coordinator.showHistoryList()
        return render()
    }

    public func render() -> HistoryListViewModel {
        let entries = repository.loadHistory().map { record in
            HistoryListEntryViewModel(
                id: record.id,
                timestamp: record.timestamp,
                timestampText: formatter.formatTimestamp(record.timestamp),
                statusLabel: SessionResultStatusMessage.text(for: record.status)
            )
        }

        return HistoryListViewModel(
            title: "History",
            entries: entries
        )
    }
}
