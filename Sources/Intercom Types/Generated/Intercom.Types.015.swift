import Coder_Macros
public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Article: Hashable, Sendable, JSON.Coded {
        @Absent(Intercom.Article.TypeValue.article)
        public let type: Intercom.Article.TypeValue
        public var statistics: Intercom.ArticleStatistics?
        public var id: String?
        public var workspaceId: String?
        public var contentId: String?
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: Int64?
        public var state: Intercom.Article.State?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var hasUnpublishedChanges: Bool?
        public var draftUpdatedAt: Int64?
        public var url: String?
        public var parentIds: [Int64]?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var createdById: Int64?
        public var updatedById: Int64?
        public var excludeFromArticleSuggestions: Bool?
        public var helpCenterAudience: Intercom.Article.HelpCenterAudience?
        public var scheduledPublishAt: Int64?
        public var scheduledUnpublishAt: Int64?
        public var defaultLocale: String?
        public var translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>?
        public var tags: Intercom.Tags?
        public var folderId: Int64?

        public init(
            statistics: Intercom.ArticleStatistics? = nil,
            id: String? = nil,
            workspaceId: String? = nil,
            contentId: String? = nil,
            title: String? = nil,
            description: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            authorId: Int64? = nil,
            state: Intercom.Article.State? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            hasUnpublishedChanges: Bool? = nil,
            draftUpdatedAt: Int64? = nil,
            url: String? = nil,
            parentIds: [Int64]? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            createdById: Int64? = nil,
            updatedById: Int64? = nil,
            excludeFromArticleSuggestions: Bool? = nil,
            helpCenterAudience: Intercom.Article.HelpCenterAudience? = nil,
            scheduledPublishAt: Int64? = nil,
            scheduledUnpublishAt: Int64? = nil,
            defaultLocale: String? = nil,
            translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>? = nil,
            tags: Intercom.Tags? = nil,
            folderId: Int64? = nil
        ) {
            self.statistics = statistics
            self.id = id
            self.workspaceId = workspaceId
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
            self.parentIds = parentIds
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.createdById = createdById
            self.updatedById = updatedById
            self.excludeFromArticleSuggestions = excludeFromArticleSuggestions
            self.helpCenterAudience = helpCenterAudience
            self.scheduledPublishAt = scheduledPublishAt
            self.scheduledUnpublishAt = scheduledUnpublishAt
            self.defaultLocale = defaultLocale
            self.translatedContent = translatedContent
            self.tags = tags
            self.folderId = folderId
            self.type = .article
        }

        private init(
            type: Intercom.Article.TypeValue,
            statistics: Intercom.ArticleStatistics?,
            id: String?,
            workspaceId: String?,
            contentId: String?,
            title: String?,
            description: String?,
            body: String?,
            bodyMarkdown: String?,
            authorId: Int64?,
            state: Intercom.Article.State?,
            createdAt: Int64?,
            updatedAt: Int64?,
            hasUnpublishedChanges: Bool?,
            draftUpdatedAt: Int64?,
            url: String?,
            parentIds: [Int64]?,
            audienceIds: [Int64]?,
            aiChatbotAvailability: Bool?,
            aiCopilotAvailability: Bool?,
            aiSalesAgentAvailability: Bool?,
            createdById: Int64?,
            updatedById: Int64?,
            excludeFromArticleSuggestions: Bool?,
            helpCenterAudience: Intercom.Article.HelpCenterAudience?,
            scheduledPublishAt: Int64?,
            scheduledUnpublishAt: Int64?,
            defaultLocale: String?,
            translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>?,
            tags: Intercom.Tags?,
            folderId: Int64?
        ) {
            self.type = type
            self.statistics = statistics
            self.id = id
            self.workspaceId = workspaceId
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
            self.parentIds = parentIds
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.createdById = createdById
            self.updatedById = updatedById
            self.excludeFromArticleSuggestions = excludeFromArticleSuggestions
            self.helpCenterAudience = helpCenterAudience
            self.scheduledPublishAt = scheduledPublishAt
            self.scheduledUnpublishAt = scheduledUnpublishAt
            self.defaultLocale = defaultLocale
            self.translatedContent = translatedContent
            self.tags = tags
            self.folderId = folderId
        }
    }
}

extension Intercom.Article.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.Article.State {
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

extension Intercom.Article.HelpCenterAudience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "everyone": .everyone
            case "all_users": .allUsers
            case "all_visitors": .allVisitors
            case "all_leads": .allLeads
            case "all_visitors_and_leads": .allVisitorsAndLeads
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyone: "everyone"
        case .allUsers: "all_users"
        case .allVisitors: "all_visitors"
        case .allLeads: "all_leads"
        case .allVisitorsAndLeads: "all_visitors_and_leads"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Intercom.Article {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case article
    }
}

extension Intercom.Article {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}

extension Intercom.Article {
    public enum HelpCenterAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyone
        case allUsers
        case allVisitors
        case allLeads
        case allVisitorsAndLeads
        case restricted
        case other(String)
    }
}
