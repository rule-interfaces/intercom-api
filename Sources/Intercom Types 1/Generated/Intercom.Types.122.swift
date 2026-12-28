public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeRelationshipType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: Int64?
        public var name: String?
        public var description: String?
        public var dataType: String?
        public var required: Bool?
        public var visibleToTeamIds: [String]?
        public var archived: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var adminId: String?
        public var reference: Intercom.ConversationAttributeRelationshipType.Reference?

        public init(
            type: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            dataType: String? = nil,
            required: Bool? = nil,
            visibleToTeamIds: [String]? = nil,
            archived: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            adminId: String? = nil,
            reference: Intercom.ConversationAttributeRelationshipType.Reference? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.description = description
            self.dataType = dataType
            self.required = required
            self.visibleToTeamIds = visibleToTeamIds
            self.archived = archived
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.adminId = adminId
            self.reference = reference
        }
    }
}

extension Intercom.ConversationAttributeRelationshipType.Reference.TypeValue {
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

extension Intercom.ConversationAttributeRelationshipType.Reference {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case many
        case other(String)
    }
}

extension Intercom.ConversationAttributeRelationshipType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reference: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ConversationAttributeRelationshipType.Reference.TypeValue?
        public var objectTypeId: String?

        public init(type: Intercom.ConversationAttributeRelationshipType.Reference.TypeValue? = nil, objectTypeId: String? = nil) {
            self.type = type
            self.objectTypeId = objectTypeId
        }
    }
}
