public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Articles: Articles.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts1.Articles.Tags { get }
            var versions: IntercomContracts1.Articles.Versions { get }
            var search: IntercomContracts1.Articles.Search { get }
            var draft: IntercomContracts1.Articles.Draft { get }
            func list(_ query: IntercomContracts1.Articles.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ArticleList
            func create(_ request: IntercomContracts1.Articles.Request.Create) async throws(Intercom.Failure) -> Intercom.Article
            func get(articleId: Int64) async throws(Intercom.Failure) -> Intercom.Article
            func update(articleId: Int64, _ request: IntercomContracts1.Articles.Request.Update) async throws(Intercom.Failure) -> Intercom.Article
            func delete(articleId: Int64) async throws(Intercom.Failure) -> Intercom.DeletedArticleObject
        }
    }
}

extension IntercomContracts1.Articles: HTTP.Interface {}

extension IntercomContracts1.Articles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "articles"
        HTTP.Query.form(IntercomContracts1.Articles.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Articles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "articles"
        HTTP.Body.json(IntercomContracts1.Articles.Request.Create.self)
    }
}

extension IntercomContracts1.Articles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("articles/search")
        "articles"
        \.articleId
    }
}

extension IntercomContracts1.Articles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "articles"
        \.articleId
        HTTP.Body.json(IntercomContracts1.Articles.Request.Update.self)
    }
}

extension IntercomContracts1.Articles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "articles"
        \.articleId
    }
}

extension IntercomContracts1.Articles {
    public enum Request {}
}

extension IntercomContracts1.Articles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Articles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: Int64?
        public var state: IntercomContracts1.Articles.Request.Create.State?
        public var parentId: Int64?
        public var parentIds: [Int64]?
        public var locale: String?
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
            state: IntercomContracts1.Articles.Request.Create.State? = nil,
            parentId: Int64? = nil,
            parentIds: [Int64]? = nil,
            locale: String? = nil,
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
            self.locale = locale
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

extension IntercomContracts1.Articles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: Int64?
        public var state: IntercomContracts1.Articles.Request.Update.State?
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
            state: IntercomContracts1.Articles.Request.Update.State? = nil,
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

extension IntercomContracts1.Articles.Request.Create.State {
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

extension IntercomContracts1.Articles.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}

extension IntercomContracts1.Articles.Request.Update.State {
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

extension IntercomContracts1.Articles.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}
