import XCTest
@testable import RecoveryHRWatch

private final class MockHRSensorProvider: HRSensorProvider {
    var startCalled = 0
    var stopCalled = 0
    var shouldFailStart = false
    var shouldFailStop = false
    var sampleCallback: ((HRSample) -> Void)?

    func startStreaming(onSample: @escaping (HRSample) -> Void) throws {
        startCalled += 1
        if shouldFailStart { throw NSError(domain: "sensor", code: 1) }
        sampleCallback = onSample
    }

    func stopStreaming() throws {
        stopCalled += 1
        if shouldFailStop { throw NSError(domain: "sensor", code: 2) }
    }
}

private final class RecordingSubscriber: HRStreamSubscriber {
    private(set) var events: [HRStreamEvent] = []

    func handle(event: HRStreamEvent) {
        events.append(event)
    }
}

final class LiveHRSessionManagerTests: XCTestCase {
    func testStartAndStopTransitionsLifecycleStates() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)

        XCTAssertEqual(manager.start(), .running)
        XCTAssertEqual(manager.state, .running)
        XCTAssertEqual(provider.startCalled, 1)

        XCTAssertEqual(manager.stop(), .idle)
        XCTAssertEqual(manager.state, .idle)
        XCTAssertEqual(provider.stopCalled, 1)
    }

    func testSampleEventPublishesToSubscribers() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        let subscriber = RecordingSubscriber()
        manager.addSubscriber(subscriber)

        _ = manager.start(at: Date(timeIntervalSince1970: 10))
        provider.sampleCallback?(HRSample(bpm: 100, timestamp: Date(timeIntervalSince1970: 11)))

        XCTAssertEqual(subscriber.events.count, 2)
        guard case .sampleReceived(let sample) = subscriber.events[1] else {
            return XCTFail("Expected sampleReceived event")
        }
        XCTAssertEqual(sample.bpm, 100)
    }

    func testBridgeTriggersStartAndStopWithGuidedLifecycle() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        let bridge = HRSessionLifecycleBridge(sessionManager: manager)

        bridge.guidedSessionDidStart()
        bridge.guidedSessionDidEnd()

        XCTAssertEqual(provider.startCalled, 1)
        XCTAssertEqual(provider.stopCalled, 1)
    }

    func testStartFailureSetsFailedState() {
        let provider = MockHRSensorProvider()
        provider.shouldFailStart = true
        let manager = LiveHRSessionManager(sensorProvider: provider)

        let state = manager.start()

        guard case .failed(let reason) = state else {
            return XCTFail("Expected failed state")
        }
        XCTAssertEqual(reason, "start_failed")
    }

    func testRepeatedStartWhileRunningDoesNotCallProviderTwice() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)

        XCTAssertEqual(manager.start(), .running)
        XCTAssertEqual(manager.start(), .running)

        XCTAssertEqual(provider.startCalled, 1)
        XCTAssertEqual(manager.state, .running)
    }

    func testStopWhileIdleIsNoOp() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)

        XCTAssertEqual(manager.stop(), .idle)
        XCTAssertEqual(provider.stopCalled, 0)
        XCTAssertEqual(manager.state, .idle)
    }

    func testStopFailureSetsFailedStateAndSubsequentCallsRemainStable() {
        let provider = MockHRSensorProvider()
        let manager = LiveHRSessionManager(sensorProvider: provider)
        provider.shouldFailStop = true
        _ = manager.start()

        let firstStop = manager.stop()
        let secondStop = manager.stop()
        let restartAttempt = manager.start()

        guard case .failed(let firstReason) = firstStop else {
            return XCTFail("Expected stop failure to set failed state")
        }
        XCTAssertEqual(firstReason, "stop_failed")
        XCTAssertEqual(secondStop, firstStop)
        XCTAssertEqual(restartAttempt, firstStop)
        XCTAssertEqual(provider.stopCalled, 1)
        XCTAssertEqual(provider.startCalled, 1)
    }
}
