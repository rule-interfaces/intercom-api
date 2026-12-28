public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.RoleList
            func get(id: String) async throws(Intercom.Failure) -> Intercom.Role
        }
    }
}

extension IntercomContracts2.Roles: HTTP.Interface {}

extension IntercomContracts2.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "roles"
    }
}

extension IntercomContracts2.Roles.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "roles"
        \.id
    }
}
