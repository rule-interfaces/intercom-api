public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension IntercomContracts1.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Draft: Draft.Interface, Sendable {
        public protocol Interface {
            var publish: IntercomContracts1.Articles.Draft.Publish { get }
            func get(articleId: Int64) async throws(Intercom.Failure) -> Intercom.Article
            func replace(articleId: Int64, _ request: IntercomContracts1.Articles.Draft.Request.Replace) async throws(Intercom.Failure) -> Intercom.Article
        }
    }
}

extension IntercomContracts1.Articles.Draft: HTTP.Interface {}

extension IntercomContracts1.Articles.Draft.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "articles"
        \.articleId
        "draft"
    }
}

extension IntercomContracts1.Articles.Draft.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "articles"
        \.articleId
        "draft"
        HTTP.Body.json(IntercomContracts1.Articles.Draft.Request.Replace.self)
    }
}

extension IntercomContracts1.Articles.Draft {
    public enum Request {}
}

extension IntercomContracts1.Articles.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: Int64?
        public var state: IntercomContracts1.Articles.Draft.Request.Replace.State?
        public var parentId: String?
        public var parentIds: [Int64]?
        public var translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>?
        public var folderId: Int64?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var scheduledPublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scheduledUnpublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: String? = nil,
            description: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            authorId: Int64? = nil,
            state: IntercomContracts1.Articles.Draft.Request.Replace.State? = nil,
            parentId: String? = nil,
            parentIds: [Int64]? = nil,
            translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>? = nil,
            folderId: Int64? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            scheduledPublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledUnpublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.description = description
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.authorId = authorId
            self.state = state
            self.parentId = parentId
            self.parentIds = parentIds
            self.translatedContent = translatedContent
            self.folderId = folderId
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.scheduledPublishAt = scheduledPublishAt
            self.scheduledUnpublishAt = scheduledUnpublishAt
        }
    }
}

extension IntercomContracts1.Articles.Draft.Request.Replace.State {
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

extension IntercomContracts1.Articles.Draft.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}
