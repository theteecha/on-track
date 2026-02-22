import Foundation

public final class LiveHRPipeline: HRStreamSubscriber {
    private let buffer: HRSampleBuffer
    private let qualityMonitor: HRDataQualityMonitor
    private var subscribers: [HRStreamSubscriber] = []

    public init(
        buffer: HRSampleBuffer = HRSampleBuffer(),
        qualityMonitor: HRDataQualityMonitor = HRDataQualityMonitor()
    ) {
        self.buffer = buffer
        self.qualityMonitor = qualityMonitor
    }

    public func addSubscriber(_ subscriber: HRStreamSubscriber) {
        subscribers.append(subscriber)
    }

    public func ingest(_ sample: HRSample) {
        buffer.append(sample)
        qualityMonitor.observe(sample: sample)
        publish(.sampleReceived(sample))
    }

    public func handle(event: HRStreamEvent) {
        switch event {
        case .sampleReceived(let sample):
            ingest(sample)
        case .gapDetected:
            qualityMonitor.recordGapDetected()
            publish(event)
        case .streamStarted, .streamStopped:
            publish(event)
        }
    }

    public func snapshot() -> LiveHRPipelineSnapshot {
        LiveHRPipelineSnapshot(
            samples: buffer.allSamples(),
            latestSample: buffer.lastSample(),
            qualityMetrics: qualityMonitor.metrics()
        )
    }

    private func publish(_ event: HRStreamEvent) {
        subscribers.forEach { $0.handle(event: event) }
    }
}
