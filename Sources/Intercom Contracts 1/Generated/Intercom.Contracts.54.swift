public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpAllowlist: IpAllowlist.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.IpAllowlist
            func update(_ request: IntercomContracts1.IpAllowlist.Request.Update) async throws(Intercom.Failure) -> Intercom.IpAllowlist
        }
    }
}

extension IntercomContracts1.IpAllowlist: HTTP.Interface {}

extension IntercomContracts1.IpAllowlist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ip_allowlist"
    }
}

extension IntercomContracts1.IpAllowlist.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ip_allowlist"
        HTTP.Body.json(IntercomContracts1.IpAllowlist.Request.Update.self)
    }
}

extension IntercomContracts1.IpAllowlist {
    public enum Request {}
}

extension IntercomContracts1.IpAllowlist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var enabled: Bool?
        public var ipAllowlist: [String]?

        public init(type: String? = nil, enabled: Bool? = nil, ipAllowlist: [String]? = nil) {
            self.type = type
            self.enabled = enabled
            self.ipAllowlist = ipAllowlist
        }
    }
}
