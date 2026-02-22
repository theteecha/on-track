import Foundation

public final class SessionHistoryRepository {
    private let store: SessionHistoryStore
    private let idFactory: () -> String

    public init(
        store: SessionHistoryStore = InMemorySessionHistoryStore(),
        idFactory: @escaping () -> String = { UUID().uuidString }
    ) {
        self.store = store
        self.idFactory = idFactory
    }

    @discardableResult
    public func save(payload: SessionResultPayload) -> SessionHistoryRecord {
        let record = SessionHistoryRecord(
            id: idFactory(),
            timestamp: payload.timestamp,
            status: payload.status,
            metrics: payload.metrics
        )
        store.save(record)
        return record
    }

    public func loadHistory() -> [SessionHistoryRecord] {
        store.loadAll()
    }

    public func loadEntry(id: String) -> SessionHistoryRecord? {
        store.load(id: id)
    }
}
