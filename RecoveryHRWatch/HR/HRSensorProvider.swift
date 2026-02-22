import Foundation

public protocol HRSensorProvider: AnyObject {
    func startStreaming(onSample: @escaping (HRSample) -> Void) throws
    func stopStreaming() throws
}
