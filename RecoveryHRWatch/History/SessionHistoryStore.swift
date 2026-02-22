import Foundation

public protocol SessionHistoryStore {
    func save(_ record: SessionHistoryRecord)
    func loadAll() -> [SessionHistoryRecord]
    func load(id: String) -> SessionHistoryRecord?
}
