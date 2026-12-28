public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConversationAttributeRelationshipRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let dataType: Intercom.CreateConversationAttributeRelationshipRequest.DataType
        public var reference: Intercom.CreateConversationAttributeRelationshipRequest.Reference
        public var description: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?

        public init(name: String, reference: Intercom.CreateConversationAttributeRelationshipRequest.Reference, description: String? = nil, required: Bool? = nil, visibleToTeamIds: [String]? = nil) {
            self.name = name
            self.reference = reference
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.dataType = .relationship
        }

        private init(
            name: String,
            dataType: Intercom.CreateConversationAttributeRelationshipRequest.DataType,
            reference: Intercom.CreateConversationAttributeRelationshipRequest.Reference,
            description: String?,
            required: Bool?,
            visibleToTeamIds: [String]?
        ) {
            self.name = name
            self.dataType = dataType
            self.reference = reference
            self.description = description
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
        }
    }
}

extension Intercom.CreateConversationAttributeRelationshipRequest.DataType {
    public var description: String { rawValue }
}

extension Intercom.CreateConversationAttributeRelationshipRequest.Reference.TypeValue {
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

extension Intercom.CreateConversationAttributeRelationshipRequest.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case many
        case other(String)
    }
}

extension Intercom.CreateConversationAttributeRelationshipRequest {
    public enum DataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relationship
    }
}

extension Intercom.CreateConversationAttributeRelationshipRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.CreateConversationAttributeRelationshipRequest.Reference.TypeValue
        public var objectTypeId: String

        public init(type: Intercom.CreateConversationAttributeRelationshipRequest.Reference.TypeValue, objectTypeId: String) {
            self.type = type
            self.objectTypeId = objectTypeId
        }
    }
}
