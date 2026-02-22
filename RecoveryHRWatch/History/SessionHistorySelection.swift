import Foundation

public struct SessionHistorySelection: Equatable {
    public let entryID: String

    public init(entryID: String) {
        self.entryID = entryID
    }
}
