import Foundation

public struct MetricSampleTimeline {
    public let samples: [HRSample]

    public init(samples: [HRSample]) {
        self.samples = samples.sorted { $0.timestamp < $1.timestamp }
    }

    public func samples(in window: MetricWindow) -> [HRSample] {
        samples.filter { window.contains($0.timestamp) }
    }

    public func samples(after timestamp: Date, in window: MetricWindow) -> [HRSample] {
        samples(in: window).filter { $0.timestamp > timestamp }
    }
}
