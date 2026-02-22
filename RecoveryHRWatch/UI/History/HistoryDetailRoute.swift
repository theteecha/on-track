import Foundation

public struct HistoryDetailRoute {
    private let repository: SessionHistoryRepository

    public init(repository: SessionHistoryRepository) {
        self.repository = repository
    }

    public func open(selection: SessionHistorySelection) -> HistoryDetailViewModel {
        guard let record = repository.loadEntry(id: selection.entryID) else {
            return .missing()
        }
        return render(record: record)
    }

    public func render(record: SessionHistoryRecord) -> HistoryDetailViewModel {
        HistoryDetailView(record: record).render()
    }
}
