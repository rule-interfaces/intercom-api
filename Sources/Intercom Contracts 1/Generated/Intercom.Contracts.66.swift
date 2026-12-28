public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            func list(contactId: String, _ query: IntercomContracts1.Contacts.Notes.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.NoteList
            func create(contactId: String, _ request: IntercomContracts1.Contacts.Notes.Request.Create) async throws(Intercom.Failure) -> Intercom.Note
        }
    }
}

extension IntercomContracts1.Contacts.Notes: HTTP.Interface {}

extension IntercomContracts1.Contacts.Notes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "notes"
        HTTP.Query.form(IntercomContracts1.Contacts.Notes.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Contacts.Notes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts"
        \.contactId
        "notes"
        HTTP.Body.json(IntercomContracts1.Contacts.Notes.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Notes {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Notes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: IntercomContracts1.Contacts.Notes.Request.ListQuery.Order?

        public init(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Contacts.Notes.Request.ListQuery.Order? = nil) {
            self.page = page
            self.perPage = perPage
            self.order = order
        }
    }
}

extension IntercomContracts1.Contacts.Notes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var adminId: String?

        public init(body: String, adminId: String? = nil) {
            self.body = body
            self.adminId = adminId
        }
    }
}

extension IntercomContracts1.Contacts.Notes.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension IntercomContracts1.Contacts.Notes.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
