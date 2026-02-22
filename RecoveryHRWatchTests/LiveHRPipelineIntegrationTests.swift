import XCTest
@testable import RecoveryHRWatch

private final class MockHRSensorProviderForPipeline: HRSensorProvider {
    var startCalled = 0
    var stopCalled = 0
    var sampleCallback: ((HRSample) -> Void)?

    func startStreaming(onSample: @escaping (HRSample) -> Void) throws {
        startCalled += 1
        sampleCallback = onSample
    }

    func stopStreaming() throws {
        stopCalled += 1
    }
}

private final class PipelineRecordingSubscriber: HRStreamSubscriber {
    private(set) var events: [HRStreamEvent] = []

    func handle(event: HRStreamEvent) {
        events.append(event)
    }
}

final class LiveHRPipelineIntegrationTests: XCTestCase {
    func testPipelineReceivesEventsFromSessionManagerLifecycle() {
        let provider = MockHRSensorProviderForPipeline()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        let pipeline = LiveHRPipeline()
        let recorder = PipelineRecordingSubscriber()

        pipeline.addSubscriber(recorder)
        manager.addSubscriber(pipeline)

        _ = manager.start(at: Date(timeIntervalSince1970: 100))
        _ = manager.stop(at: Date(timeIntervalSince1970: 130))

        XCTAssertEqual(recorder.events.count, 2)
        guard case .streamStarted = recorder.events[0] else {
            return XCTFail("Expected streamStarted")
        }
        guard case .streamStopped = recorder.events[1] else {
            return XCTFail("Expected streamStopped")
        }
    }

    func testPipelinePreservesSampleTimestampsAndValues() {
        let provider = MockHRSensorProviderForPipeline()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        let pipeline = LiveHRPipeline()

        manager.addSubscriber(pipeline)
        _ = manager.start()

        let t1 = Date(timeIntervalSince1970: 200)
        let t2 = Date(timeIntervalSince1970: 202)
        provider.sampleCallback?(HRSample(bpm: 88, timestamp: t1))
        provider.sampleCallback?(HRSample(bpm: 92, timestamp: t2))

        let snapshot = pipeline.snapshot()
        XCTAssertEqual(snapshot.samples.count, 2)
        XCTAssertEqual(snapshot.samples[0].timestamp, t1)
        XCTAssertEqual(snapshot.samples[1].bpm, 92)
    }

    func testPipelineTracksMissingAndNoisyConditions() {
        let provider = MockHRSensorProviderForPipeline()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        let pipeline = LiveHRPipeline()

        manager.addSubscriber(pipeline)
        _ = manager.start()

        provider.sampleCallback?(HRSample(bpm: 0, timestamp: Date(timeIntervalSince1970: 300), quality: .missing))
        provider.sampleCallback?(HRSample(bpm: 180, timestamp: Date(timeIntervalSince1970: 301), quality: .noisy))
        manager.reportGap(at: Date(timeIntervalSince1970: 305), expectedWithin: 1)

        let metrics = pipeline.snapshot().qualityMetrics
        XCTAssertEqual(metrics.missingCount, 2)
        XCTAssertEqual(metrics.noisyCount, 1)
    }
}
