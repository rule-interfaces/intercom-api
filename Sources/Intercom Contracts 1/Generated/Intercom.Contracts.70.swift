public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deleted: Deleted.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.Contacts.Deleted.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.DeletedContactList
        }
    }
}

extension IntercomContracts1.Contacts.Deleted: HTTP.Interface {}

extension IntercomContracts1.Contacts.Deleted.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "contacts/deleted"
        HTTP.Query.form(IntercomContracts1.Contacts.Deleted.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Contacts.Deleted {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Deleted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var escapeIdentity: Bool?

        public init(perPage: Int64? = nil, page: Int64? = nil, escapeIdentity: Bool? = nil) {
            self.perPage = perPage
            self.page = page
            self.escapeIdentity = escapeIdentity
        }
    }
}
