import Foundation
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

public class NativeWindow {}
public class InteractiveIcon {}
public class NativeApplication {
    public static let nativeApplication = NativeApplication()
    private init() {}
    public static var supportsSystemTrayIcon: Bool {
        #if canImport(AppKit)
        return true
        #else
        return false
        #endif
    }
    public private(set) var activeWindow: NativeWindow?
    public var applicationID: String {
        return Bundle.main.bundleIdentifier ?? ""
    }
    public var autoExit: Bool = true
    public private(set) var icon: InteractiveIcon? = nil
    public func isCompiledAOT() -> Bool {
        return false
    }
    public private(set) var openedWindows: [NativeWindow] = []
    public var startAtLogin: Bool = false
    public func exit(_ code: Int = 0) {
        Foundation.exit(Int32(code))
    }
    public func isSetAsDefaultApplication(extension ext: String) -> Bool {
        return false
    }
    public func removeAsDefaultApplication(extension ext: String) {}
    public func setAsDefaultApplication(extension ext: String) {}
}
