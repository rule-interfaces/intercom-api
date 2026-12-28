public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Admins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Away: Away.Interface, Sendable {
        public protocol Interface {
            func update(adminId: Int64, _ request: IntercomContracts1.Admins.Away.Request.Update) async throws(Intercom.Failure) -> Intercom.Admin?
        }
    }
}

extension IntercomContracts1.Admins.Away: HTTP.Interface {}

extension IntercomContracts1.Admins.Away.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admins"
        \.adminId
        "away"
        HTTP.Body.json(IntercomContracts1.Admins.Away.Request.Update.self)
    }
}

extension IntercomContracts1.Admins.Away {
    public enum Request {}
}

extension IntercomContracts1.Admins.Away.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var awayModeEnabled: Bool
        public var awayModeReassign: Bool
        public var awayStatusReasonId: Int64?

        public init(awayModeEnabled: Bool, awayModeReassign: Bool, awayStatusReasonId: Int64? = nil) {
            self.awayModeEnabled = awayModeEnabled
            self.awayModeReassign = awayModeReassign
            self.awayStatusReasonId = awayStatusReasonId
        }
    }
}
