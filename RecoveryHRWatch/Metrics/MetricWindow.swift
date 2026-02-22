import Foundation

public struct MetricWindow: Equatable {
    public let type: MetricWindowType
    public let start: Date
    public let end: Date

    public init(type: MetricWindowType, start: Date, end: Date) {
        self.type = type
        self.start = start
        self.end = end
    }

    public var duration: TimeInterval {
        end.timeIntervalSince(start)
    }

    public func contains(_ timestamp: Date) -> Bool {
        timestamp >= start && timestamp <= end
    }
}
