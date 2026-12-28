public import IETF_RFC_9110
public import Intercom_Types_1

extension Intercom {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Swift.String?, reason: Swift.String?, request: Swift.String?)
        case unreachable
        case unreadable
    }
}
