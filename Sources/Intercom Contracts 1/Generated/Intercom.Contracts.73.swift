public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: IntercomContracts1.Contacts.Search.Request.CreateQuery,
                _ request: IntercomContracts1.Contacts.Search.Request.Create
            ) async throws(Intercom.Failure) -> Intercom.ContactList
        }
    }
}

extension IntercomContracts1.Contacts.Search: HTTP.Interface {}

extension IntercomContracts1.Contacts.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "contacts/search"
        HTTP.Query.form(IntercomContracts1.Contacts.Search.Request.CreateQuery.self)
        HTTP.Body.json(IntercomContracts1.Contacts.Search.Request.Create.self)
    }
}

extension IntercomContracts1.Contacts.Search {
    public enum Request {}
}

extension IntercomContracts1.Contacts.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeMergeHistory: Bool?
        public var escapeIdentity: Bool?

        public init(includeMergeHistory: Bool? = nil, escapeIdentity: Bool? = nil) {
            self.includeMergeHistory = includeMergeHistory
            self.escapeIdentity = escapeIdentity
        }
    }
}

extension IntercomContracts1.Contacts.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: IntercomContracts1.Contacts.Search.Request.Create.Query
        public var pagination: Intercom.StartingAfterPaging?
        public var sort: IntercomContracts1.Contacts.Search.Request.Create.Sort?

        public init(
            query: IntercomContracts1.Contacts.Search.Request.Create.Query,
            pagination: Intercom.StartingAfterPaging? = nil,
            sort: IntercomContracts1.Contacts.Search.Request.Create.Sort? = nil
        ) {
            self.query = query
            self.pagination = pagination
            self.sort = sort
        }
    }
}

extension IntercomContracts1.Contacts.Search.Request.Create.Query {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["field", "operator"]) { return .singleFilterSearchRequest(try Intercom.SingleFilterSearchRequest.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["operator", "value"]) { return .multipleFilterSearchRequest(try Intercom.MultipleFilterSearchRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .singleFilterSearchRequest(let value): try Intercom.SingleFilterSearchRequest.coder.json(value)
                case .multipleFilterSearchRequest(let value): try Intercom.MultipleFilterSearchRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts1.Contacts.Search.Request.Create.Sort.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ascending": .ascending
            case "descending": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ascending: "ascending"
        case .descending: "descending"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Contacts.Search.Request.Create.Sort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ascending
        case descending
        case other(String)
    }
}

extension IntercomContracts1.Contacts.Search.Request.Create {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case singleFilterSearchRequest(Intercom.SingleFilterSearchRequest)
        indirect case multipleFilterSearchRequest(Intercom.MultipleFilterSearchRequest)
        case other(JSON)
    }
}

extension IntercomContracts1.Contacts.Search.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sort: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var order: IntercomContracts1.Contacts.Search.Request.Create.Sort.Order?

        public init(field: String? = nil, order: IntercomContracts1.Contacts.Search.Request.Create.Sort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}
