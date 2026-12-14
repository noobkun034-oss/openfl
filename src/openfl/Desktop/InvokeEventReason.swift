public enum InvokeEventReason: Int {
    case LOGIN = 0
    case NOTIFICATION = 1
    case OPEN_URL = 2
    case STANDARD = 3
    public static func fromString(value: String?) -> InvokeEventReason? {
        switch value {
        case "login": return .LOGIN
        case "notification": return .NOTIFICATION
        case "openURL": return .OPEN_URL
        case "standard": return .STANDARD
        default: return nil
        }
    }
    public func toString() -> String {
        switch self {
        case .LOGIN: return "login"
        case .NOTIFICATION: return "notification"
        case .OPEN_URL: return "openURL"
        case .STANDARD: return "standard"
        }
    }
}
