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

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: IntercomContracts2.Conversations.Search.Request.CreateQuery,
                _ request: IntercomContracts2.Conversations.Search.Request.Create
            ) async throws(Intercom.Failure) -> Intercom.ConversationList
        }
    }
}

extension IntercomContracts2.Conversations.Search: HTTP.Interface {}

extension IntercomContracts2.Conversations.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations/search"
        HTTP.Query.form(IntercomContracts2.Conversations.Search.Request.CreateQuery.self)
        HTTP.Body.json(IntercomContracts2.Conversations.Search.Request.Create.self)
    }
}

extension IntercomContracts2.Conversations.Search {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var includeMonitors: Bool?
        public var includeScorecards: Bool?

        public init(includeMonitors: Bool? = nil, includeScorecards: Bool? = nil) {
            self.includeMonitors = includeMonitors
            self.includeScorecards = includeScorecards
        }
    }
}

extension IntercomContracts2.Conversations.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: IntercomContracts2.Conversations.Search.Request.Create.Query
        public var pagination: Intercom.StartingAfterPaging?
        public var sort: IntercomContracts2.Conversations.Search.Request.Create.Sort?

        public init(
            query: IntercomContracts2.Conversations.Search.Request.Create.Query,
            pagination: Intercom.StartingAfterPaging? = nil,
            sort: IntercomContracts2.Conversations.Search.Request.Create.Sort? = nil
        ) {
            self.query = query
            self.pagination = pagination
            self.sort = sort
        }
    }
}

extension IntercomContracts2.Conversations.Search.Request.Create.Query {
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

extension IntercomContracts2.Conversations.Search.Request.Create.Sort.Order {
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

extension IntercomContracts2.Conversations.Search.Request.Create.Sort {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ascending
        case descending
        case other(String)
    }
}

extension IntercomContracts2.Conversations.Search.Request.Create {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case singleFilterSearchRequest(Intercom.SingleFilterSearchRequest)
        indirect case multipleFilterSearchRequest(Intercom.MultipleFilterSearchRequest)
        case other(JSON)
    }
}

extension IntercomContracts2.Conversations.Search.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sort: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var order: IntercomContracts2.Conversations.Search.Request.Create.Sort.Order?

        public init(field: String, order: IntercomContracts2.Conversations.Search.Request.Create.Sort.Order? = nil) {
            self.field = field
            self.order = order
        }
    }
}
