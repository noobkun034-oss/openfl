import foundation

public class DockIcon {
  public func bounce(priority: NotificationType = INFORMATIONAL) {
    throw NSError(
        domain: "DockIconError",
        code: -1,
        userInfo: [NSLocalizedDescriptionKey: "Not supported"]
    )
  }
}
