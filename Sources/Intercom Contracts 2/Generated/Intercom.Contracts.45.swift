public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionTypes: SubscriptionTypes.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.SubscriptionTypeList
            func get(id: String) async throws(Intercom.Failure) -> Intercom.SubscriptionType
        }
    }
}

extension IntercomContracts2.SubscriptionTypes: HTTP.Interface {}

extension IntercomContracts2.SubscriptionTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "subscription_types"
    }
}

extension IntercomContracts2.SubscriptionTypes.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "subscription_types"
        \.id
    }
}
