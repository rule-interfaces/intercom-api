public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var contentId: String?
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: Int64?
        public var state: Intercom.ArticleContent.State?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var hasUnpublishedChanges: Bool?
        public var draftUpdatedAt: Int64?
        public var url: String?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var createdById: Int64?
        public var updatedById: Int64?

        public init(
            type: String? = nil,
            contentId: String? = nil,
            title: String? = nil,
            description: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            authorId: Int64? = nil,
            state: Intercom.ArticleContent.State? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            hasUnpublishedChanges: Bool? = nil,
            draftUpdatedAt: Int64? = nil,
            url: String? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            createdById: Int64? = nil,
            updatedById: Int64? = nil
        ) {
            self.type = type
            self.contentId = contentId
            self.title = title
            self.description = description
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.authorId = authorId
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.hasUnpublishedChanges = hasUnpublishedChanges
            self.draftUpdatedAt = draftUpdatedAt
            self.url = url
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.createdById = createdById
            self.updatedById = updatedById
        }
    }
}

extension Intercom.ArticleContent.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Intercom.ArticleContent {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}
