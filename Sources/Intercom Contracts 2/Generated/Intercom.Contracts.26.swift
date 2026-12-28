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
    public struct DataConnectors: DataConnectors.Interface, Sendable {
        public protocol Interface {
            var executionResults: IntercomContracts2.DataConnectors.ExecutionResults { get }
            var versions: IntercomContracts2.DataConnectors.Versions { get }
            func get(_ query: IntercomContracts2.DataConnectors.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.DataConnectorList
            func create(_ request: IntercomContracts2.DataConnectors.Request.Create) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail
            func get(dataConnectorId: String, _ query: IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail
            func update(dataConnectorId: String, _ request: IntercomContracts2.DataConnectors.Request.Update) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail
            func delete(dataConnectorId: String) async throws(Intercom.Failure) -> Intercom.DeletedDataConnectorObject
        }
    }
}

extension IntercomContracts2.DataConnectors: HTTP.Interface {}

extension IntercomContracts2.DataConnectors.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        HTTP.Query.form(IntercomContracts2.DataConnectors.Request.GetQuery.self)
    }
}

extension IntercomContracts2.DataConnectors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data_connectors"
        HTTP.Body.json(IntercomContracts2.DataConnectors.Request.Create.self)
    }
}

extension IntercomContracts2.DataConnectors.GetDataConnectorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data_connectors"
        \.dataConnectorId
        HTTP.Query.form(IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.self)
    }
}

extension IntercomContracts2.DataConnectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "data_connectors"
        \.dataConnectorId
        HTTP.Body.json(IntercomContracts2.DataConnectors.Request.Update.self)
    }
}

extension IntercomContracts2.DataConnectors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "data_connectors"
        \.dataConnectorId
    }
}

extension IntercomContracts2.DataConnectors {
    public enum Request {}
}

extension IntercomContracts2.DataConnectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var startingAfter: String?

        public init(perPage: Int64? = nil, startingAfter: String? = nil) {
            self.perPage = perPage
            self.startingAfter = startingAfter
        }
    }
}

extension IntercomContracts2.DataConnectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var internalDescription: String?
        public var httpMethod: IntercomContracts2.DataConnectors.Request.Create.HttpMethod?
        public var url: String?
        public var body: String?
        public var directFinUsage: Bool?
        public var audiences: [IntercomContracts2.DataConnectors.Request.Create.Audiences]?
        public var headers: [IntercomContracts2.DataConnectors.Request.Create.Headers]?
        public var dataInputs: [IntercomContracts2.DataConnectors.Request.Create.DataInputs]?
        public var customerAuthentication: Bool?
        public var bypassAuthentication: Bool?
        public var enforceAuth: Bool?
        public var validateMissingAttributes: Bool?
        public var mockResponse: JSON?
        public var tokenIds: [String]?

        public init(
            name: String,
            description: String? = nil,
            internalDescription: String? = nil,
            httpMethod: IntercomContracts2.DataConnectors.Request.Create.HttpMethod? = nil,
            url: String? = nil,
            body: String? = nil,
            directFinUsage: Bool? = nil,
            audiences: [IntercomContracts2.DataConnectors.Request.Create.Audiences]? = nil,
            headers: [IntercomContracts2.DataConnectors.Request.Create.Headers]? = nil,
            dataInputs: [IntercomContracts2.DataConnectors.Request.Create.DataInputs]? = nil,
            customerAuthentication: Bool? = nil,
            bypassAuthentication: Bool? = nil,
            enforceAuth: Bool? = nil,
            validateMissingAttributes: Bool? = nil,
            mockResponse: JSON? = nil,
            tokenIds: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.internalDescription = internalDescription
            self.httpMethod = httpMethod
            self.url = url
            self.body = body
            self.directFinUsage = directFinUsage
            self.audiences = audiences
            self.headers = headers
            self.dataInputs = dataInputs
            self.customerAuthentication = customerAuthentication
            self.bypassAuthentication = bypassAuthentication
            self.enforceAuth = enforceAuth
            self.validateMissingAttributes = validateMissingAttributes
            self.mockResponse = mockResponse
            self.tokenIds = tokenIds
        }
    }
}

extension IntercomContracts2.DataConnectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDataConnectorIdQuery: Hashable, Sendable, Form.Coded {
        public var stateVersion: IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.StateVersion?

        public init(stateVersion: IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.StateVersion? = nil) {
            self.stateVersion = stateVersion
        }
    }
}

extension IntercomContracts2.DataConnectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var internalDescription: String?
        public var state: IntercomContracts2.DataConnectors.Request.Update.State?
        public var httpMethod: IntercomContracts2.DataConnectors.Request.Update.HttpMethod?
        public var url: String?
        public var body: String?
        public var directFinUsage: Bool?
        public var audiences: [IntercomContracts2.DataConnectors.Request.Update.Audiences]?
        public var headers: [IntercomContracts2.DataConnectors.Request.Update.Headers]?
        public var dataInputs: [IntercomContracts2.DataConnectors.Request.Update.DataInputs]?
        public var customerAuthentication: Bool?
        public var bypassAuthentication: Bool?
        public var enforceAuth: Bool?
        public var validateMissingAttributes: Bool?
        public var mockResponse: JSON?
        public var tokenIds: [String]?

        public init(
            name: String? = nil,
            description: String? = nil,
            internalDescription: String? = nil,
            state: IntercomContracts2.DataConnectors.Request.Update.State? = nil,
            httpMethod: IntercomContracts2.DataConnectors.Request.Update.HttpMethod? = nil,
            url: String? = nil,
            body: String? = nil,
            directFinUsage: Bool? = nil,
            audiences: [IntercomContracts2.DataConnectors.Request.Update.Audiences]? = nil,
            headers: [IntercomContracts2.DataConnectors.Request.Update.Headers]? = nil,
            dataInputs: [IntercomContracts2.DataConnectors.Request.Update.DataInputs]? = nil,
            customerAuthentication: Bool? = nil,
            bypassAuthentication: Bool? = nil,
            enforceAuth: Bool? = nil,
            validateMissingAttributes: Bool? = nil,
            mockResponse: JSON? = nil,
            tokenIds: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.internalDescription = internalDescription
            self.state = state
            self.httpMethod = httpMethod
            self.url = url
            self.body = body
            self.directFinUsage = directFinUsage
            self.audiences = audiences
            self.headers = headers
            self.dataInputs = dataInputs
            self.customerAuthentication = customerAuthentication
            self.bypassAuthentication = bypassAuthentication
            self.enforceAuth = enforceAuth
            self.validateMissingAttributes = validateMissingAttributes
            self.mockResponse = mockResponse
            self.tokenIds = tokenIds
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Create.HttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Create.Audiences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "leads": .leads
            case "users": .users
            case "visitors": .visitors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .leads: "leads"
        case .users: "users"
        case .visitors: "visitors"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Create.DataInputs.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "decimal": .decimal
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .decimal: "decimal"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Create.DataInputs {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case decimal
        case boolean
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Create {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Create {
    public enum Audiences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case leads
        case users
        case visitors
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataInputs: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: IntercomContracts2.DataConnectors.Request.Create.DataInputs.TypeValue
        public var description: String
        public var required: Bool
        public var defaultValue: String?

        public init(name: String, type: IntercomContracts2.DataConnectors.Request.Create.DataInputs.TypeValue, description: String, required: Bool, defaultValue: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.required = required
            self.defaultValue = defaultValue
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.StateVersion {
    public var description: String { rawValue }
}

extension IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery {
    public enum StateVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case live
    }
}

extension IntercomContracts2.DataConnectors.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Update.HttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            case "patch": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .patch: "patch"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Update.Audiences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "leads": .leads
            case "users": .users
            case "visitors": .visitors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .leads: "leads"
        case .users: "users"
        case .visitors: "visitors"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Update.DataInputs.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "decimal": .decimal
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .decimal: "decimal"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Update.DataInputs {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case decimal
        case boolean
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Update {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Update {
    public enum Audiences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case leads
        case users
        case visitors
        case other(String)
    }
}

extension IntercomContracts2.DataConnectors.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension IntercomContracts2.DataConnectors.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataInputs: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: IntercomContracts2.DataConnectors.Request.Update.DataInputs.TypeValue
        public var description: String
        public var required: Bool
        public var defaultValue: String?

        public init(name: String, type: IntercomContracts2.DataConnectors.Request.Update.DataInputs.TypeValue, description: String, required: Bool, defaultValue: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.required = required
            self.defaultValue = defaultValue
        }
    }
}
