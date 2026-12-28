public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSnippet: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var title: String?
        public var locale: String?
        public var jsonBlocks: [JSON]?
        public var bodyMarkdown: String?
        public var chatbotAvailability: Int64?
        public var copilotAvailability: Int64?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var audienceIds: [Int64]?

        public init(
            type: String? = nil,
            id: String? = nil,
            title: String? = nil,
            locale: String? = nil,
            jsonBlocks: [JSON]? = nil,
            bodyMarkdown: String? = nil,
            chatbotAvailability: Int64? = nil,
            copilotAvailability: Int64? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            audienceIds: [Int64]? = nil
        ) {
            self.type = type
            self.id = id
            self.title = title
            self.locale = locale
            self.jsonBlocks = jsonBlocks
            self.bodyMarkdown = bodyMarkdown
            self.chatbotAvailability = chatbotAvailability
            self.copilotAvailability = copilotAvailability
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.audienceIds = audienceIds
        }
    }
}
