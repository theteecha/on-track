import Foundation

public final class HRSampleBuffer {
    private let capacity: Int
    private var samples: [HRSample] = []

    public init(capacity: Int = 300) {
        self.capacity = max(1, capacity)
    }

    public func append(_ sample: HRSample) {
        samples.append(sample)
        if samples.count > capacity {
            samples.removeFirst(samples.count - capacity)
        }
    }

    public func allSamples() -> [HRSample] {
        samples
    }

    public func lastSample() -> HRSample? {
        samples.last
    }

    public func clear() {
        samples.removeAll(keepingCapacity: true)
    }
}
