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
import JSON

extension IntercomContracts1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MergeHistories: MergeHistories.Interface, Sendable {
        public protocol Interface {
            func list(contactId: String, _ query: IntercomContracts1.Contacts.MergeHistories.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.MergeHistoryList
        }
    }
}

extension IntercomContracts1.Contacts.MergeHistories: HTTP.Interface {}

extension IntercomContracts1.Contacts.MergeHistories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("contacts/bulk/{}", "contacts/find_by_external_id/{}")
        "contacts"
        \.contactId
        "merge_histories"
        HTTP.Query.form(IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Contacts.MergeHistories {
    public enum Request {}
}

extension IntercomContracts1.Contacts.MergeHistories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.Order?

        public init(cursor: String? = nil, perPage: Int64? = nil, order: IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.Order? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
        }
    }
}

extension IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension IntercomContracts1.Contacts.MergeHistories.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
