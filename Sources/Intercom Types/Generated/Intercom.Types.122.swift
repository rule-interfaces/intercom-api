public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationAttributeListType: Hashable, Sendable, JSON.Coded {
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
        public var options: [Intercom.ConversationAttributeOption]?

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
            options: [Intercom.ConversationAttributeOption]? = nil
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
            self.options = options
        }
    }
}
