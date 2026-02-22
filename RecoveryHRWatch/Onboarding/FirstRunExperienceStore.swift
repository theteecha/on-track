import Foundation

public protocol FirstRunExperienceStore: AnyObject {
    func hasSeenFirstRunExplanation() -> Bool
    func markFirstRunExplanationSeen()
}
