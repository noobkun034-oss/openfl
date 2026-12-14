#if canImport(UIKit)
import UIKit
public typealias PlatformImage = UIImage
#elseif canImport(AppKit)
import AppKit
public typealias PlatformImage = NSImage
#endif

public class Icon {
  public init() {
    super()
  }
  public var bitmaps: [PlatformImage] = []
}
