import Foundation

public final class LiveHRSessionManager {
    private let sensorProvider: HRSensorProvider
    private var subscribers: [HRStreamSubscriber] = []

    public private(set) var state: HRSessionState = .idle

    public init(sensorProvider: HRSensorProvider) {
        self.sensorProvider = sensorProvider
    }

    public func addSubscriber(_ subscriber: HRStreamSubscriber) {
        subscribers.append(subscriber)
    }

    @discardableResult
    public func start(at timestamp: Date = Date()) -> HRSessionState {
        guard case .idle = state else { return state }

        state = .starting
        do {
            try sensorProvider.startStreaming { [weak self] sample in
                self?.publish(.sampleReceived(sample))
            }
            state = .running
            publish(.streamStarted(at: timestamp))
        } catch {
            state = .failed(reason: "start_failed")
        }
        return state
    }

    @discardableResult
    public func stop(at timestamp: Date = Date()) -> HRSessionState {
        guard case .running = state else { return state }

        state = .stopping
        do {
            try sensorProvider.stopStreaming()
            state = .idle
            publish(.streamStopped(at: timestamp))
        } catch {
            state = .failed(reason: "stop_failed")
        }
        return state
    }

    public func reportGap(at timestamp: Date = Date(), expectedWithin seconds: TimeInterval) {
        publish(.gapDetected(at: timestamp, expectedWithinSeconds: seconds))
    }

    private func publish(_ event: HRStreamEvent) {
        subscribers.forEach { $0.handle(event: event) }
    }
}
