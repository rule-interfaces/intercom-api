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

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attributes: Attributes.Interface, Sendable {
        public protocol Interface {
            var options: IntercomContracts2.Conversations.Attributes.Options { get }
            func get(_ query: IntercomContracts2.Conversations.Attributes.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.ConversationAttributeList
            func create(_ request: Intercom.CreateConversationAttributeRequest) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
            func get(id: Int64) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
            func update(id: Int64, _ request: IntercomContracts2.Conversations.Attributes.Request.Update) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
            func delete(id: Int64) async throws(Intercom.Failure) -> Intercom.ConversationAttribute
        }
    }
}

extension IntercomContracts2.Conversations.Attributes: HTTP.Interface {}

extension IntercomContracts2.Conversations.Attributes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations/attributes"
        HTTP.Query.form(IntercomContracts2.Conversations.Attributes.Request.GetQuery.self)
    }
}

extension IntercomContracts2.Conversations.Attributes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations/attributes"
        HTTP.Body.json(Intercom.CreateConversationAttributeRequest.self)
    }
}

extension IntercomContracts2.Conversations.Attributes.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations/attributes"
        \.id
    }
}

extension IntercomContracts2.Conversations.Attributes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "conversations/attributes"
        \.id
        HTTP.Body.json(IntercomContracts2.Conversations.Attributes.Request.Update.self)
    }
}

extension IntercomContracts2.Conversations.Attributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations/attributes"
        \.id
    }
}

extension IntercomContracts2.Conversations.Attributes {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Attributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeArchived: Bool?

        public init(includeArchived: Bool? = nil) {
            self.includeArchived = includeArchived
        }
    }
}

extension IntercomContracts2.Conversations.Attributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var multiline: Bool?
        public var required: Bool?
        public var visibleToTeamIds: [String]?
        public var reference: IntercomContracts2.Conversations.Attributes.Request.Update.Reference?

        public init(
            name: String? = nil,
            description: String? = nil,
            multiline: Bool? = nil,
            required: Bool? = nil,
            visibleToTeamIds: [String]? = nil,
            reference: IntercomContracts2.Conversations.Attributes.Request.Update.Reference? = nil
        ) {
            self.name = name
            self.description = description
            self.multiline = multiline
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.reference = reference
        }
    }
}

extension IntercomContracts2.Conversations.Attributes.Request.Update.Reference.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one": .one
            case "many": .many
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "one"
        case .many: "many"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.Conversations.Attributes.Request.Update.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case many
        case other(String)
    }
}

extension IntercomContracts2.Conversations.Attributes.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: IntercomContracts2.Conversations.Attributes.Request.Update.Reference.TypeValue
        public var objectTypeId: String?

        public init(type: IntercomContracts2.Conversations.Attributes.Request.Update.Reference.TypeValue, objectTypeId: String? = nil) {
            self.type = type
            self.objectTypeId = objectTypeId
        }
    }
}
