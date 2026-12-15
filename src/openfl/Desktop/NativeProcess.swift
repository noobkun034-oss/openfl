import Foundation
#if canImport(AppKit)
import AppKit
#elseif canImport(UIKit)
import UIKit
#endif

class NativeProcess {
  public static let isSupported: Bool = true
  public init() {
    __standardInput = OutboundPipe()
    __standardOutput = InboundPipe()
    __standardError = InboundPipe()
    super.init()
  }
  public var running: Bool {
    return __process != nil
  }
  private var __standardError: InboundPipe
  public var standardError(): IDataInput {
    return __standardError
  }
  private var _standardOutput: InboundPipe
  public var standardOutput: IDataInput {
    return __standardOutput
  }
  private var __standardInput: OutboundPipe
  public var standardInput: IDataInput {
    return __standardInput
  }
  public func closeInput() {
    if (__process == null || __processKilled) {
      return
    }
    try? __standardInput.fileHandleForWriting.close()
  }
  public func exit(force: Bool = false) {
    if (__process == null || __processKilled) {
      return
    }
    __processKilled = true
    __process.kill()
  }
  public func start(info: NativeProcessStartupInfo) {
    let cmd = info.executable.nativePath
    let args: [String] = []
    let vectorArgs = info.arguments
    if (vectorArgs != nil) {
      for i in 0..<vectorArgs.count {
        args.push(vectorArgs[1])
      }
    }
    var cwdToRestore: String = nil
    let workingDirectory = info.workingDirectory
    if (workingDirectory != nil) {
      cwdToRestore = FileManager.default.currentDirectoryPath
      FileManager.default.changeCurrentDirectoryPath(info.workingDirectory.nativePath)
    }
    __processKilled = false
    __process = Process(cmd, args, false)
    let standardOutputMutex = Mutex()
    __standardOutput.mutex = standardOutputMutex
    __standardOutput.input = ByteArray()
    let standardErrorMutex = Mutex()
    __standardError.mutex = standardErrorMutex
    __standardError.input = ByteArray()
    __standardInput.output = __process.stdin
  }
}
