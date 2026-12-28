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

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomObjectInstances: CustomObjectInstances.Interface, Sendable {
        public protocol Interface {
            func get(
                customObjectTypeIdentifier: String,
                _ query: IntercomContracts2.CustomObjectInstances.Request.GetCustomObjectTypeIdentifierQuery
            ) async throws(Intercom.Failure) -> IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierQuery
            func create(customObjectTypeIdentifier: String, _ request: IntercomContracts2.CustomObjectInstances.Request.Create) async throws(Intercom.Failure) -> Intercom.CustomObjectInstance?
            func delete(
                customObjectTypeIdentifier: String,
                _ query: IntercomContracts2.CustomObjectInstances.Request.DeleteCustomObjectTypeIdentifierQuery
            ) async throws(Intercom.Failure) -> Intercom.CustomObjectInstanceDeleted
            func get(
                customObjectTypeIdentifier: String,
                customObjectInstanceId: String
            ) async throws(Intercom.Failure) -> IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierCustomObjectInstanceId
            func delete(customObjectTypeIdentifier: String, customObjectInstanceId: String) async throws(Intercom.Failure) -> Intercom.CustomObjectInstanceDeleted
        }
    }
}

extension IntercomContracts2.CustomObjectInstances: HTTP.Interface {}

extension IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "custom_object_instances"
        \.customObjectTypeIdentifier
        HTTP.Query.form(IntercomContracts2.CustomObjectInstances.Request.GetCustomObjectTypeIdentifierQuery.self)
    }
}

extension IntercomContracts2.CustomObjectInstances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "custom_object_instances"
        \.customObjectTypeIdentifier
        HTTP.Body.json(IntercomContracts2.CustomObjectInstances.Request.Create.self)
    }
}

extension IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "custom_object_instances"
        \.customObjectTypeIdentifier
        HTTP.Query.form(IntercomContracts2.CustomObjectInstances.Request.DeleteCustomObjectTypeIdentifierQuery.self)
    }
}

extension IntercomContracts2.CustomObjectInstances.GetCustomObjectTypeIdentifierCustomObjectInstanceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "custom_object_instances"
        \.customObjectTypeIdentifier
        \.customObjectInstanceId
    }
}

extension IntercomContracts2.CustomObjectInstances.DeleteCustomObjectTypeIdentifierCustomObjectInstanceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "custom_object_instances"
        \.customObjectTypeIdentifier
        \.customObjectInstanceId
    }
}

extension IntercomContracts2.CustomObjectInstances {
    public enum Request {}
}

extension IntercomContracts2.CustomObjectInstances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCustomObjectTypeIdentifierQuery: Hashable, Sendable, Form.Coded {
        public var referencesContactId: String?
        public var referencesConversationId: String?
        public var externalId: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(referencesContactId: String? = nil, referencesConversationId: String? = nil, externalId: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.referencesContactId = referencesContactId
            self.referencesConversationId = referencesConversationId
            self.externalId = externalId
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts2.CustomObjectInstances.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var externalCreatedAt: Int64?
        public var externalUpdatedAt: Int64?
        public var customAttributes: [String: IntercomContracts2.CustomObjectInstances.Request.Create.CustomAttributes]?

        public init(
            externalId: String? = nil,
            externalCreatedAt: Int64? = nil,
            externalUpdatedAt: Int64? = nil,
            customAttributes: [String: IntercomContracts2.CustomObjectInstances.Request.Create.CustomAttributes]? = nil
        ) {
            self.externalId = externalId
            self.externalCreatedAt = externalCreatedAt
            self.externalUpdatedAt = externalUpdatedAt
            self.customAttributes = customAttributes
        }
    }
}

extension IntercomContracts2.CustomObjectInstances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteCustomObjectTypeIdentifierQuery: Hashable, Sendable, Form.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}

extension IntercomContracts2.CustomObjectInstances {
    public enum Reply {}
}

extension IntercomContracts2.CustomObjectInstances.Reply {
    public enum GetCustomObjectTypeIdentifierQuery: Hashable, Sendable, JSON.Coded {
        indirect case customObjectInstancesPaginatedList(Intercom.CustomObjectInstancesPaginatedList)
        indirect case customObjectInstanceNotFound(Intercom.CustomObjectInstanceNotFound)
        indirect case customObjectInstance(Intercom.CustomObjectInstance)
        case other(JSON)
    }
}

extension IntercomContracts2.CustomObjectInstances.Reply {
    public enum GetCustomObjectTypeIdentifierCustomObjectInstanceId: Hashable, Sendable, JSON.Coded {
        indirect case customObjectInstanceNotFound(Intercom.CustomObjectInstanceNotFound)
        indirect case customObjectInstance(Intercom.CustomObjectInstance)
        case other(JSON)
    }
}

extension IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierQuery {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["data"]) { return .customObjectInstancesPaginatedList(try Intercom.CustomObjectInstancesPaginatedList.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["found"]) { return .customObjectInstanceNotFound(try Intercom.CustomObjectInstanceNotFound.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["id"]) { return .customObjectInstance(try Intercom.CustomObjectInstance.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customObjectInstancesPaginatedList(let value): try Intercom.CustomObjectInstancesPaginatedList.coder.json(value)
                case .customObjectInstanceNotFound(let value): try Intercom.CustomObjectInstanceNotFound.coder.json(value)
                case .customObjectInstance(let value): try Intercom.CustomObjectInstance.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.CustomObjectInstances.Request.Create.CustomAttributes {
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
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension IntercomContracts2.CustomObjectInstances.Request.Create {
    public enum CustomAttributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([String])
        case other(JSON)
    }
}

extension IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierCustomObjectInstanceId {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["found"]) { return .customObjectInstanceNotFound(try Intercom.CustomObjectInstanceNotFound.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["id"]) { return .customObjectInstance(try Intercom.CustomObjectInstance.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customObjectInstanceNotFound(let value): try Intercom.CustomObjectInstanceNotFound.coder.json(value)
                case .customObjectInstance(let value): try Intercom.CustomObjectInstance.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
