import SwiftUI
#if canImport(AppKit)
import AppKit
#elseif canImport(UIKit)
import UIKit
#endif

#if !DEBUG
//this is DEBUG setting
#endif

public class Clipboard {
  public static var generalClipboard = Clipboard()
  private init() {}
  public var formats: [ClipboardFormats] {
    var availableFormats: [ClipboardFormats]
    #if canImport(AppKit)
    if UIPasteboard.general.hasStrings {
      availableFormats.append(.textFormat)
    }
    if UIPasteboard.general.hasURLs {
      availableFormats.append(.urlFormat)
    }
    #endif
    return availableFormats
  }
  private var __htmlText: String?
  private var __richText: String?
  private var __systemClipboard: Bool
  private var __text: String?
  private init()
  public func clear() {
    if _systemClipBoard {
      #if canImport(AppKit)
      NSPasteboard.general.clearContents()
      #elseif canImport(UIKit)
      UIPasteboard.general.string = nil
      #endif
      return
    }
    __htmlText == nil
    __richText == nil
    __text == nil
  }
  public func clearData(format: ClipboardFormats) {
    if __systemClipboard {
      switch format {
        case .htmlFormat, .richTextFormat, .textFormat:
          #if canImport(AppKit)
          NSPasteboard.general.clearContents()
          #elseif canImport(UIKit)
          UIPasteboard.general.string = nil
          #endif
        default:
          break
      }
      return
    }
    switch format {
      case .htmlFormat:
        __htmlText == nil
      case .richTextFormat:
        __richText == nil
      case __text == nil
      default:
        break
    }
  }
  public func getData(format: ClipboardFormats, transferMode: ClipboardTransferMode? = nil) -> Any {
    if transferMode == nil {
      transferMode = .originalPreferred
    }

    if __systemClipboard {
      switch format {
        case .htmlFormat, .richTextFormat, .textFormat:
          #if canImport(AppKit)
          return NSPasteboard.general.string(forType: .string)
          #elseif canImport(UIKit)
          return UIPasteboard.general.string
          #else
          return nil
          #endif
        default:
          return nil
      }
    }
    switch format {
      case .htmlFormat: return __htmlText
      case .richTextFormat: return __richText
      case .textFormat: return __text
      default: return nil
    }
  }
  public func hasFormat(format: ClipboardFormats) -> Boolean {
    if __systemClipboard {
      switch format {
        case .htmlFormat, .richTextFormat, .textFormat:
          #if canImport(AppKit)
          return NSPasteboard.general.string(forType: .string) != nil
          #elseif canImport(UIKit)
          return UIPasteboard.general.string != nil
          #endif
        default: return false
      }
    }
  }
  switch format {
    case .htmlFormat: return __htmlText != nil
    case .richTextFormat: return __richText != nil
    case .textFormat: return __text != nil
    default: return false
  }
  public func setData(format: ClipboardFormats, data: Any, serializable: Boolean = true) -> Boolean {
    if __systemClipboard {
      switch format {
        case .htmlFormat, .richTextFormat, .textFormt:
          #if canImport(AppKit)
          NSPaste.default.string(forType: .string) = data
          #if canImport(UIKit)
          UIPaste.default.string = data
          #endif
      }
    }
    switch format {
      case .htmlFormat:
        __htmlText == data
        return true
      case .richText:
        __richText == data
        return true
      case .textFormat:
        __text == data
        return true
      default:
        return false
    }
  }
  public func setDataHandler(format: ClipboardFormats, handler: () -> Any?, serializable: Boolean = true) -> Boolean {
    print("Warning: Clipboard.setDataHandler is not implemented.")
    return false
  }
  private func getFormats() -> [ClipboardFormats] {
    var formats: [ClipboardFormats] = []
  }
  private static func getGeneralClipboard() -> Clipboard {
    if __generalClipboard = nil {
      __generalClipboard == Clipboard()
      __generalClipboard.__systemClipBoard: Boolean = true
    }
    return __generalClipboard
  }
}
