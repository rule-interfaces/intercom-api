public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnectorDetail: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var description: String?
        public var internalDescription: String?
        public var state: Intercom.DataConnectorDetail.State?
        public var url: String?
        public var body: String?
        public var headers: [Intercom.DataConnectorDetail.Headers]?
        public var httpMethod: Intercom.DataConnectorDetail.HttpMethod?
        public var directFinUsage: Bool?
        public var audiences: [Intercom.DataConnectorDetail.Audiences]?
        public var executionType: Intercom.DataConnectorDetail.ExecutionType?
        public var configurationResponseType: Intercom.DataConnectorDetail.ConfigurationResponseType?
        public var dataTransformationType: Intercom.DataConnectorDetail.DataTransformationType?
        public var transformCodeBlock: Intercom.DataConnectorDetail.TransformCodeBlock?
        public var clientFunctionName: String?
        public var clientFunctionTimeoutMs: Int64?
        public var dataInputs: [Intercom.DataConnectorDetail.DataInputs]?
        public var responseFields: [Intercom.DataConnectorDetail.ResponseFields]?
        public var objectMappings: [Intercom.DataConnectorDetail.ObjectMappings]?
        public var tokenIds: [String]?
        public var customerAuthentication: Bool?
        public var bypassAuthentication: Bool?
        public var enforceAuth: Bool?
        public var validateMissingAttributes: Bool?
        public var createdByAdminId: String?
        public var updatedByAdminId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var executionResultsUrl: String?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            internalDescription: String? = nil,
            state: Intercom.DataConnectorDetail.State? = nil,
            url: String? = nil,
            body: String? = nil,
            headers: [Intercom.DataConnectorDetail.Headers]? = nil,
            httpMethod: Intercom.DataConnectorDetail.HttpMethod? = nil,
            directFinUsage: Bool? = nil,
            audiences: [Intercom.DataConnectorDetail.Audiences]? = nil,
            executionType: Intercom.DataConnectorDetail.ExecutionType? = nil,
            configurationResponseType: Intercom.DataConnectorDetail.ConfigurationResponseType? = nil,
            dataTransformationType: Intercom.DataConnectorDetail.DataTransformationType? = nil,
            transformCodeBlock: Intercom.DataConnectorDetail.TransformCodeBlock? = nil,
            clientFunctionName: String? = nil,
            clientFunctionTimeoutMs: Int64? = nil,
            dataInputs: [Intercom.DataConnectorDetail.DataInputs]? = nil,
            responseFields: [Intercom.DataConnectorDetail.ResponseFields]? = nil,
            objectMappings: [Intercom.DataConnectorDetail.ObjectMappings]? = nil,
            tokenIds: [String]? = nil,
            customerAuthentication: Bool? = nil,
            bypassAuthentication: Bool? = nil,
            enforceAuth: Bool? = nil,
            validateMissingAttributes: Bool? = nil,
            createdByAdminId: String? = nil,
            updatedByAdminId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executionResultsUrl: String? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.description = description
            self.internalDescription = internalDescription
            self.state = state
            self.url = url
            self.body = body
            self.headers = headers
            self.httpMethod = httpMethod
            self.directFinUsage = directFinUsage
            self.audiences = audiences
            self.executionType = executionType
            self.configurationResponseType = configurationResponseType
            self.dataTransformationType = dataTransformationType
            self.transformCodeBlock = transformCodeBlock
            self.clientFunctionName = clientFunctionName
            self.clientFunctionTimeoutMs = clientFunctionTimeoutMs
            self.dataInputs = dataInputs
            self.responseFields = responseFields
            self.objectMappings = objectMappings
            self.tokenIds = tokenIds
            self.customerAuthentication = customerAuthentication
            self.bypassAuthentication = bypassAuthentication
            self.enforceAuth = enforceAuth
            self.validateMissingAttributes = validateMissingAttributes
            self.createdByAdminId = createdByAdminId
            self.updatedByAdminId = updatedByAdminId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.executionResultsUrl = executionResultsUrl
        }
    }
}

extension Intercom.DataConnectorDetail.State {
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

extension Intercom.DataConnectorDetail.HttpMethod {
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

extension Intercom.DataConnectorDetail.Audiences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "leads": .leads
            case "visitors": .visitors
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .leads: "leads"
        case .visitors: "visitors"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ExecutionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_side": .serverSide
            case "client_side": .clientSide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverSide: "server_side"
        case .clientSide: "client_side"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ConfigurationResponseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "test_response_type": .testResponseType
            case "mock_response_type": .mockResponseType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .testResponseType: "test_response_type"
        case .mockResponseType: "mock_response_type"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.DataTransformationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_access": .fullAccess
            case "redacted_access": .redactedAccess
            case "code_block_transformation": .codeBlockTransformation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "full_access"
        case .redactedAccess: "redacted_access"
        case .codeBlockTransformation: "code_block_transformation"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.DataInputs.TypeValue {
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

extension Intercom.DataConnectorDetail.DataInputs {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case decimal
        case boolean
        case other(String)
    }
}

extension Intercom.DataConnectorDetail.ResponseFields.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "string": .string
            case "integer": .integer
            case "decimal": .decimal
            case "datetime": .datetime
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .string: "string"
        case .integer: "integer"
        case .decimal: "decimal"
        case .datetime: "datetime"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ResponseFields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case string
        case integer
        case decimal
        case datetime
        case boolean
        case other(String)
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings.IntercomObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings.MappingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "primitive_mapping": .primitiveMapping
            case "context_mapping": .contextMapping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primitiveMapping: "primitive_mapping"
        case .contextMapping: "context_mapping"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings {
    public enum MappingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primitiveMapping
        case contextMapping
        case other(String)
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings.IntercomObjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings {
    public enum IntercomObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case user
        case other(String)
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings {
    public enum IntercomObjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case user
        case other(String)
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeMappings: Hashable, Sendable, JSON.Coded {
        public var responseAttributePath: String?
        public var intercomAttributeIdentifier: String?
        public var mappingType: Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings.MappingType?

        public init(responseAttributePath: String? = nil, intercomAttributeIdentifier: String? = nil, mappingType: Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings.MappingType? = nil) {
            self.responseAttributePath = responseAttributePath
            self.intercomAttributeIdentifier = intercomAttributeIdentifier
            self.mappingType = mappingType
        }
    }
}

extension Intercom.DataConnectorDetail.ObjectMappings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceMappings: Hashable, Sendable, JSON.Coded {
        public var intercomObjectType: Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings.IntercomObjectType?
        public var intercomAttributeIdentifier: String?

        public init(intercomObjectType: Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings.IntercomObjectType? = nil, intercomAttributeIdentifier: String? = nil) {
            self.intercomObjectType = intercomObjectType
            self.intercomAttributeIdentifier = intercomAttributeIdentifier
        }
    }
}

extension Intercom.DataConnectorDetail {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Intercom.DataConnectorDetail {
    public enum HttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    public enum Audiences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case leads
        case visitors
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    public enum ExecutionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverSide
        case clientSide
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    public enum ConfigurationResponseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case testResponseType
        case mockResponseType
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    public enum DataTransformationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case redactedAccess
        case codeBlockTransformation
        case other(String)
    }
}

extension Intercom.DataConnectorDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformCodeBlock: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var language: String?

        public init(code: String? = nil, language: String? = nil) {
            self.code = code
            self.language = language
        }
    }
}

extension Intercom.DataConnectorDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataInputs: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Intercom.DataConnectorDetail.DataInputs.TypeValue?
        public var description: String?
        public var required: Bool?
        public var defaultValue: String?

        public init(name: String? = nil, type: Intercom.DataConnectorDetail.DataInputs.TypeValue? = nil, description: String? = nil, required: Bool? = nil, defaultValue: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.required = required
            self.defaultValue = defaultValue
        }
    }
}

extension Intercom.DataConnectorDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFields: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var type: Intercom.DataConnectorDetail.ResponseFields.TypeValue?
        public var exampleValue: JSON?
        public var redacted: Bool?

        public init(path: String? = nil, type: Intercom.DataConnectorDetail.ResponseFields.TypeValue? = nil, exampleValue: JSON? = nil, redacted: Bool? = nil) {
            self.path = path
            self.type = type
            self.exampleValue = exampleValue
            self.redacted = redacted
        }
    }
}

extension Intercom.DataConnectorDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectMappings: Hashable, Sendable, JSON.Coded {
        public var responseObjectPath: String?
        public var intercomObjectType: Intercom.DataConnectorDetail.ObjectMappings.IntercomObjectType?
        public var attributeMappings: [Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings]?
        public var referenceMappings: [Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings]?

        public init(
            responseObjectPath: String? = nil,
            intercomObjectType: Intercom.DataConnectorDetail.ObjectMappings.IntercomObjectType? = nil,
            attributeMappings: [Intercom.DataConnectorDetail.ObjectMappings.AttributeMappings]? = nil,
            referenceMappings: [Intercom.DataConnectorDetail.ObjectMappings.ReferenceMappings]? = nil
        ) {
            self.responseObjectPath = responseObjectPath
            self.intercomObjectType = intercomObjectType
            self.attributeMappings = attributeMappings
            self.referenceMappings = referenceMappings
        }
    }
}
