public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalArticleListItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var title: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var ownerId: Int64?
        public var authorId: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var locale: String?
        public var folderId: Int64?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var tags: Intercom.Tags?

        public init(
            id: Int64? = nil,
            title: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            ownerId: Int64? = nil,
            authorId: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            locale: String? = nil,
            folderId: Int64? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            tags: Intercom.Tags? = nil
        ) {
            self.id = id
            self.title = title
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.ownerId = ownerId
            self.authorId = authorId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.locale = locale
            self.folderId = folderId
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.tags = tags
        }
    }
}
