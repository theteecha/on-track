import Foundation

public final class HRSessionLifecycleBridge {
    private let sessionManager: LiveHRSessionManager

    public init(sessionManager: LiveHRSessionManager) {
        self.sessionManager = sessionManager
    }

    public func guidedSessionDidStart() {
        _ = sessionManager.start()
    }

    public func guidedSessionDidEnd() {
        _ = sessionManager.stop()
    }

    public func guidedSessionDidCancel() {
        _ = sessionManager.stop()
    }
}
