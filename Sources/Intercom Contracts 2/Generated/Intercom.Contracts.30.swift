public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var summaries: IntercomContracts2.Events.Summaries { get }
            func get(_ query: IntercomContracts2.Events.Request.GetQuery) async throws(Intercom.Failure) -> IntercomContracts2.Events.Reply.Get
            func create(_ request: IntercomContracts2.Events.Request.Create) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.Events: HTTP.Interface {}

extension IntercomContracts2.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        HTTP.Query.form(IntercomContracts2.Events.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Events.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "events"
        HTTP.Body.json(IntercomContracts2.Events.Request.Create.self)
    }
}

extension IntercomContracts2.Events {
    public enum Request {}
}

extension IntercomContracts2.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var filter: IntercomContracts2.Events.Request.GetQuery.Filter
        public var type: IntercomContracts2.Events.Request.GetQuery.TypeValue
        public var perPage: Int64?
        public var since: Int64?
        public var before: Int64?
        public var summary: Bool?

        public init(
            filter: IntercomContracts2.Events.Request.GetQuery.Filter,
            type: IntercomContracts2.Events.Request.GetQuery.TypeValue,
            perPage: Int64? = nil,
            since: Int64? = nil,
            before: Int64? = nil,
            summary: Bool? = nil
        ) {
            self.filter = filter
            self.type = type
            self.perPage = perPage
            self.since = since
            self.before = before
            self.summary = summary
        }
    }
}

extension IntercomContracts2.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventName: String?
        public var createdAt: Int64?
        public var userId: String?
        public var id: String?
        public var email: String?
        public var metadata: [String: IntercomContracts2.Events.Request.Create.Metadata]?

        public init(
            eventName: String? = nil,
            createdAt: Int64? = nil,
            userId: String? = nil,
            id: String? = nil,
            email: String? = nil,
            metadata: [String: IntercomContracts2.Events.Request.Create.Metadata]? = nil
        ) {
            self.eventName = eventName
            self.createdAt = createdAt
            self.userId = userId
            self.id = id
            self.email = email
            self.metadata = metadata
        }
    }
}

extension IntercomContracts2.Events {
    public enum Reply {}
}

extension IntercomContracts2.Events.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case dataEventList(Intercom.DataEventList)
        indirect case dataEventSummary(Intercom.DataEventSummary)
        case other(JSON)
    }
}

extension IntercomContracts2.Events.Request.GetQuery.Filter {
    public static var fields: Intercom.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Intercom.read(IntercomContracts2.Events.Request.GetQuery.Filter.UserIdQueryParameter.fields, node) { return .userIdQueryParameter(value) }
                if let value = Intercom.read(IntercomContracts2.Events.Request.GetQuery.Filter.IntercomUserIdQueryParameter.fields, node) { return .intercomUserIdQueryParameter(value) }
                if let value = Intercom.read(IntercomContracts2.Events.Request.GetQuery.Filter.EmailQueryParameter.fields, node) { return .emailQueryParameter(value) }
                if let value = Intercom.read(IntercomContracts2.Events.Request.GetQuery.Filter.AnonymousIdQueryParameter.fields, node) { return .anonymousIdQueryParameter(value) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .userIdQueryParameter(let value): try IntercomContracts2.Events.Request.GetQuery.Filter.UserIdQueryParameter.fields.serialize(value, into: &node)
                case .intercomUserIdQueryParameter(let value): try IntercomContracts2.Events.Request.GetQuery.Filter.IntercomUserIdQueryParameter.fields.serialize(value, into: &node)
                case .emailQueryParameter(let value): try IntercomContracts2.Events.Request.GetQuery.Filter.EmailQueryParameter.fields.serialize(value, into: &node)
                case .anonymousIdQueryParameter(let value): try IntercomContracts2.Events.Request.GetQuery.Filter.AnonymousIdQueryParameter.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension IntercomContracts2.Events.Request.GetQuery.Filter {
    @Form(keys: .snake, arrays: .repeated)
    public struct UserIdQueryParameter: Hashable, Sendable, Form.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension IntercomContracts2.Events.Request.GetQuery.Filter {
    @Form(keys: .snake, arrays: .repeated)
    public struct IntercomUserIdQueryParameter: Hashable, Sendable, Form.Coded {
        public var intercomUserId: String

        public init(intercomUserId: String) {
            self.intercomUserId = intercomUserId
        }
    }
}

extension IntercomContracts2.Events.Request.GetQuery.Filter {
    @Form(keys: .snake, arrays: .repeated)
    public struct EmailQueryParameter: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension IntercomContracts2.Events.Request.GetQuery.Filter {
    @Form(keys: .snake, arrays: .repeated)
    public struct AnonymousIdQueryParameter: Hashable, Sendable, Form.Coded {
        public var anonymousId: String

        public init(anonymousId: String) {
            self.anonymousId = anonymousId
        }
    }
}

extension IntercomContracts2.Events.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension IntercomContracts2.Events.Request.GetQuery {
    public indirect enum Filter: Hashable, Sendable, Form.Coded {
        case userIdQueryParameter(IntercomContracts2.Events.Request.GetQuery.Filter.UserIdQueryParameter)
        case intercomUserIdQueryParameter(IntercomContracts2.Events.Request.GetQuery.Filter.IntercomUserIdQueryParameter)
        case emailQueryParameter(IntercomContracts2.Events.Request.GetQuery.Filter.EmailQueryParameter)
        case anonymousIdQueryParameter(IntercomContracts2.Events.Request.GetQuery.Filter.AnonymousIdQueryParameter)
    }
}

extension IntercomContracts2.Events.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case lead
    }
}

extension IntercomContracts2.Events.Reply.Get {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["events", "pages"]) { return .dataEventList(try Intercom.DataEventList.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["events"]) { return .dataEventSummary(try Intercom.DataEventSummary.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dataEventList(let value): try Intercom.DataEventList.coder.json(value)
                case .dataEventSummary(let value): try Intercom.DataEventSummary.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Events.Request.Create.Metadata {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.Events.Request.Create {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}
