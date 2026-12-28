public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Contacts.Bulk.Delete.Request.Create) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Delete: HTTP.Interface {}

extension IntercomContracts1.Contacts.Bulk.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/bulk/delete"
        HTTP.Body.json(IntercomContracts1.Contacts.Bulk.Delete.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Bulk.Delete {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Bulk.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contacts: [IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Contacts]
        public var job: IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Job?

        public init(contacts: [IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Contacts], job: IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Job? = nil) {
            self.contacts = contacts
            self.job = job
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Delete.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension IntercomContracts1.Contacts.Bulk.Delete.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
