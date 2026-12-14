public enum ClipboardTransferMode: Int {
    case CLONE_ONLY = 0
    case CLONE_PREFERRED = 1
    case ORIGINAL_ONLY = 2
    case ORIGINAL_PREFERRED = 3
    public static func fromString(value: String?) -> ClipboardTransferMode? {
        switch value {
        case "cloneOnly": return .CLONE_ONLY
        case "clonePreferred": return .CLONE_PREFERRED
        case "originalOnly": return .ORIGINAL_ONLY
        case "originalPreferred": return .ORIGINAL_PREFERRED
        default: return nil
        }
    }
    public func toString() -> String? {
        switch self {
        case .CLONE_ONLY: return "cloneOnly"
        case .CLONE_PREFERRED: return "clonePreferred"
        case .ORIGINAL_ONLY: return "originalOnly"
        case .ORIGINAL_PREFERRED: return "originalPreferred"
        }
    }
}
