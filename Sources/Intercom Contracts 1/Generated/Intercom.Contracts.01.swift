public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Me: Me.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.AdminWithApp?
        }
    }
}

extension IntercomContracts1.Me: HTTP.Interface {}

extension IntercomContracts1.Me.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "me"
    }
}
