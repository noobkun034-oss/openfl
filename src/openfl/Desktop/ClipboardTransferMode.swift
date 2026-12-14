public enum ClipboardTransferMode: Int {
  case CLONE_ONLY = 0
  case CLONE_PREFERRED = 1
  case ORIGINAL_ONLY = 2
  case ORIGINAL_PREFERRED = 3
  private static func fromString(value: String) -> ClipboardTransferMode {
    switch value {
      case "cloneOnly": return CLONEONLY
      case "clonePreferred": return CLONEPREFERRED
      case "originalOnly": return ORIGINALONLY
      case "originalPreferred": return ORIGINALPREFERRED
      default return nil
    }
  }
  private func toStrint() -> String {
    switch self {
      case ClipboardTransferMode.CLONEONLY: return "cloneOnly"
      case ClipboardTransferMode.CLONEPREFERRED: return "clonePreferred"
      case ClipboardTransferMode.ORIGINALONLY: return "originalOnly"
      case ClipboardTransferMode.ORIGINALPREFERRED: return "originalPreferred"
      default: return nil
    }
  }
}
