public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get(contactId: String) async throws(Intercom.Failure) -> Intercom.TagList
            func create(contactId: String, _ request: IntercomContracts1.Contacts.Tags.Request.Create) async throws(Intercom.Failure) -> Intercom.Tag
            func delete(contactId: String, tagId: String) async throws(Intercom.Failure) -> Intercom.Tag
        }
    }
}

extension IntercomContracts1.Contacts.Tags: HTTP.Interface {}

extension IntercomContracts1.Contacts.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "tags"
    }
}

extension IntercomContracts1.Contacts.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        \.contactId
        "tags"
        HTTP.Body.json(IntercomContracts1.Contacts.Tags.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "contacts"
        \.contactId
        "tags"
        \.tagId
    }
}

extension IntercomContracts1.Contacts.Tags {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
