import Foundation

public enum SessionResultStatusMessage {
    public static func text(for status: SessionResultStatus) -> String {
        switch status {
        case .complete:
            return "Complete"
        case .lowData:
            return "Low Data"
        }
    }
}
