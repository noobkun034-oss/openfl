public enum ClipboardFormats: Int {
    case bitmapFormat = 0
    case fileListFormat = 1
    case htmlFormat = 2
    case richTextFormat = 3
    case textFormat = 4
    case urlFormat = 5
    public static func fromString(value: String) -> ClipboardFormats? {
        switch value {
        case "air:bitmap": return .bitmapFormat
        case "air:file list": return .fileListFormat
        case "air:html": return .htmlFormat
        case "air:rtf": return .richTextFormat
        case "air:text": return .textFormat
        case "air:url": return .urlFormat
        default: return nil
        }
    }
}
