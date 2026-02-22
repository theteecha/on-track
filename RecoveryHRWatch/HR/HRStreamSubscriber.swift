import Foundation

public protocol HRStreamSubscriber: AnyObject {
    func handle(event: HRStreamEvent)
}
