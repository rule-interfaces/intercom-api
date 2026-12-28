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
    public struct SlaRules: SlaRules.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Intercom.Failure) -> Intercom.SlaRuleList
            func get(id: String) async throws(Intercom.Failure) -> Intercom.SlaRule
        }
    }
}

extension IntercomContracts2.SlaRules: HTTP.Interface {}

extension IntercomContracts2.SlaRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sla_rules"
    }
}

extension IntercomContracts2.SlaRules.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sla_rules"
        \.id
    }
}
