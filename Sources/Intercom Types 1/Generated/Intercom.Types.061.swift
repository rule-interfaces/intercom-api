public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataConnectorVersion: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var status: Intercom.DataConnectorVersion.Status?
        public var note: String?
        public var author: Intercom.DataConnectorVersion.Author?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var entityVersionId: Int64?
        public var definition: Intercom.DataConnectorVersion.Definition?

        public init(
            type: String? = nil,
            status: Intercom.DataConnectorVersion.Status? = nil,
            note: String? = nil,
            author: Intercom.DataConnectorVersion.Author? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            entityVersionId: Int64? = nil,
            definition: Intercom.DataConnectorVersion.Definition? = nil
        ) {
            self.type = type
            self.status = status
            self.note = note
            self.author = author
            self.createdAt = createdAt
            self.entityVersionId = entityVersionId
            self.definition = definition
        }
    }
}

extension Intercom.DataConnectorVersion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "paused": .paused
            case "draft": .draft
            case "previously_live": .previouslyLive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .paused: "paused"
        case .draft: "draft"
        case .previouslyLive: "previously_live"
        case .other(let value): value
        }
    }
}

extension Intercom.DataConnectorVersion.Definition.ObjectMappings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeMappings: Hashable, Sendable, JSON.Coded {
        public var responseAttributePath: String?
        public var intercomAttributeIdentifier: String?
        public var mappingType: String?

        public init(responseAttributePath: String? = nil, intercomAttributeIdentifier: String? = nil, mappingType: String? = nil) {
            self.responseAttributePath = responseAttributePath
            self.intercomAttributeIdentifier = intercomAttributeIdentifier
            self.mappingType = mappingType
        }
    }
}

extension Intercom.DataConnectorVersion.Definition.ObjectMappings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceMappings: Hashable, Sendable, JSON.Coded {
        public var intercomObjectType: String?
        public var intercomAttributeIdentifier: String?

        public init(intercomObjectType: String? = nil, intercomAttributeIdentifier: String? = nil) {
            self.intercomObjectType = intercomObjectType
            self.intercomAttributeIdentifier = intercomAttributeIdentifier
        }
    }
}

extension Intercom.DataConnectorVersion.Definition {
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

extension Intercom.DataConnectorVersion.Definition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataInputs: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var description: String?
        public var required: Bool?
        public var defaultValue: JSON?

        public init(name: String? = nil, type: String? = nil, description: String? = nil, required: Bool? = nil, defaultValue: JSON? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.required = required
            self.defaultValue = defaultValue
        }
    }
}

extension Intercom.DataConnectorVersion.Definition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFields: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var type: String?
        public var exampleValue: JSON?
        public var redacted: Bool?

        public init(path: String? = nil, type: String? = nil, exampleValue: JSON? = nil, redacted: Bool? = nil) {
            self.path = path
            self.type = type
            self.exampleValue = exampleValue
            self.redacted = redacted
        }
    }
}

extension Intercom.DataConnectorVersion.Definition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectMappings: Hashable, Sendable, JSON.Coded {
        public var responseObjectPath: String?
        public var intercomObjectType: String?
        public var attributeMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings.AttributeMappings]?
        public var referenceMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings.ReferenceMappings]?

        public init(
            responseObjectPath: String? = nil,
            intercomObjectType: String? = nil,
            attributeMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings.AttributeMappings]? = nil,
            referenceMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings.ReferenceMappings]? = nil
        ) {
            self.responseObjectPath = responseObjectPath
            self.intercomObjectType = intercomObjectType
            self.attributeMappings = attributeMappings
            self.referenceMappings = referenceMappings
        }
    }
}

extension Intercom.DataConnectorVersion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case draft
        case previouslyLive
        case other(String)
    }
}

extension Intercom.DataConnectorVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?

        public init(id: Int64? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Intercom.DataConnectorVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definition: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var internalDescription: String?
        public var state: String?
        public var url: String?
        public var body: String?
        public var headers: [Intercom.DataConnectorVersion.Definition.Headers]?
        public var httpMethod: String?
        public var directFinUsage: Bool?
        public var audiences: [String]?
        public var executionType: String?
        public var configurationResponseType: String?
        public var dataTransformationType: String?
        public var clientFunctionName: String?
        public var clientFunctionTimeoutMs: Int64?
        public var dataInputs: [Intercom.DataConnectorVersion.Definition.DataInputs]?
        public var responseFields: [Intercom.DataConnectorVersion.Definition.ResponseFields]?
        public var objectMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings]?
        public var tokenIds: [String]?
        public var customerAuthentication: Bool?
        public var bypassAuthentication: Bool?
        public var enforceAuth: Bool?
        public var validateMissingAttributes: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            internalDescription: String? = nil,
            state: String? = nil,
            url: String? = nil,
            body: String? = nil,
            headers: [Intercom.DataConnectorVersion.Definition.Headers]? = nil,
            httpMethod: String? = nil,
            directFinUsage: Bool? = nil,
            audiences: [String]? = nil,
            executionType: String? = nil,
            configurationResponseType: String? = nil,
            dataTransformationType: String? = nil,
            clientFunctionName: String? = nil,
            clientFunctionTimeoutMs: Int64? = nil,
            dataInputs: [Intercom.DataConnectorVersion.Definition.DataInputs]? = nil,
            responseFields: [Intercom.DataConnectorVersion.Definition.ResponseFields]? = nil,
            objectMappings: [Intercom.DataConnectorVersion.Definition.ObjectMappings]? = nil,
            tokenIds: [String]? = nil,
            customerAuthentication: Bool? = nil,
            bypassAuthentication: Bool? = nil,
            enforceAuth: Bool? = nil,
            validateMissingAttributes: Bool? = nil
        ) {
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
        }
    }
}
