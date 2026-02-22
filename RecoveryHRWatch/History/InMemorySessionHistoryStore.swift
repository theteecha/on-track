import Foundation

public final class InMemorySessionHistoryStore: SessionHistoryStore {
    private var records: [SessionHistoryRecord]

    public init(records: [SessionHistoryRecord] = []) {
        self.records = records
    }

    public func save(_ record: SessionHistoryRecord) {
        records.insert(record, at: 0)
    }

    public func loadAll() -> [SessionHistoryRecord] {
        records
    }

    public func load(id: String) -> SessionHistoryRecord? {
        records.first { $0.id == id }
    }
}
