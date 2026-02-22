import Foundation

public enum HRSessionState: Equatable {
    case idle
    case starting
    case running
    case stopping
    case failed(reason: String)
}
