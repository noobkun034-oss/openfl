import Foundation
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

public class NativeApplication {
  private static var __nativeApplication: NativeApplication?
  public static var nativeApplication: NativeApplication {
      if __nativeApplication == nil {
          __nativeApplication = NativeApplication()
      }
      return __nativeApplication!
  }
  private static func getNativeApplication() -> NativeApplication {
    if (_nativeApplication = null) {
      __nativeApplcaition = NativeApplication
    }
    return __nativeApplcation
  }
  public static var supportsSystemTrayIcon: Bool {
    #if canImport(AppKit)
    return true  // Mac（macOS）はメニューバーアイコンに対応している
    #else
    return false // iPhone / iPad（iOS）は非対応
    #endif
  }
  private var __activeWindow: NativeWindow
  public var activeWindow: NativeWindow {
    return __activeWindow
  }
  public var applicationID: String {
    return Bundle.main.bundleIdentifier ?? ""
  }
  public var autoExit: Boolean = true
  public private(set) var icon: InteractiveIcon? = nil
  public var isCompiledAOT(): Boolean {
    return false
  }
  public var __openedWindows: [NativeWindow] = []
  public var openedWindow: [NativeWindow] {
    return __openedWindows()
  }
  public var startAtLogin: Bool = false
  public func exit(_ code: Int = 0) {
      Foundation.exit(Int32(code))
  }
  public func isSetAsDefaultApplication(extension: String) -> Boolean {
    return false
  }
  public func removeAsDefaultApplication(extension: String) {}
  public func setAsDefaultApplication(extension: String) {}
}
