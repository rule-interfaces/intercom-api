public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String) async throws(Intercom.Failure) -> Intercom.SubscriptionTypeList
            func create(contactId: String, _ request: IntercomContracts1.Contacts.Subscriptions.Request.Create) async throws(Intercom.Failure) -> Intercom.SubscriptionType
            func delete(contactId: String, subscriptionId: String) async throws(Intercom.Failure) -> Intercom.SubscriptionType
        }
    }
}

extension IntercomContracts1.Contacts.Subscriptions: HTTP.Interface {}

extension IntercomContracts1.Contacts.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "subscriptions"
    }
}

extension IntercomContracts1.Contacts.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        \.contactId
        "subscriptions"
        HTTP.Body.json(IntercomContracts1.Contacts.Subscriptions.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.contactId
        "subscriptions"
        \.subscriptionId
    }
}

extension IntercomContracts1.Contacts.Subscriptions {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var consentType: String?

        public init(id: String, consentType: String? = nil) {
            self.id = id
            self.consentType = consentType
        }
    }
}
