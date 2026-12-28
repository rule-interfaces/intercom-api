public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InternalArticles: InternalArticles.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts1.InternalArticles.Tags { get }
            var search: IntercomContracts1.InternalArticles.Search { get }
            func list(_ query: IntercomContracts1.InternalArticles.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.InternalArticleList
            func create(_ request: IntercomContracts1.InternalArticles.Request.Create) async throws(Intercom.Failure) -> Intercom.InternalArticle
            func get(internalArticleId: Int64) async throws(Intercom.Failure) -> Intercom.InternalArticle
            func update(internalArticleId: Int64, _ request: IntercomContracts1.InternalArticles.Request.Update) async throws(Intercom.Failure) -> Intercom.InternalArticle
            func delete(internalArticleId: Int64) async throws(Intercom.Failure) -> Intercom.DeletedInternalArticleObject
        }
    }
}

extension IntercomContracts1.InternalArticles: HTTP.Interface {}

extension IntercomContracts1.InternalArticles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "internal_articles"
        HTTP.Query.form(IntercomContracts1.InternalArticles.Request.ListQuery.self)
    }
}

extension IntercomContracts1.InternalArticles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "internal_articles"
        HTTP.Body.json(IntercomContracts1.InternalArticles.Request.Create.self)
    }
}

extension IntercomContracts1.InternalArticles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("internal_articles/search")
        "internal_articles"
        \.internalArticleId
    }
}

extension IntercomContracts1.InternalArticles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "internal_articles"
        \.internalArticleId
        HTTP.Body.json(IntercomContracts1.InternalArticles.Request.Update.self)
    }
}

extension IntercomContracts1.InternalArticles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "internal_articles"
        \.internalArticleId
    }
}

extension IntercomContracts1.InternalArticles {
    public enum Request {}
}

extension IntercomContracts1.InternalArticles.Request {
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

extension IntercomContracts1.InternalArticles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var authorId: Int64
        public var ownerId: Int64
        public var body: String?
        public var bodyMarkdown: String?
        public var jsonBlocks: [JSON]?
        public var locale: String?
        public var folderId: Int64?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?

        public init(
            title: String,
            authorId: Int64,
            ownerId: Int64,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            jsonBlocks: [JSON]? = nil,
            locale: String? = nil,
            folderId: Int64? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil
        ) {
            self.title = title
            self.authorId = authorId
            self.ownerId = ownerId
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.jsonBlocks = jsonBlocks
            self.locale = locale
            self.folderId = folderId
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
        }
    }
}

extension IntercomContracts1.InternalArticles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var jsonBlocks: [JSON]?
        public var locale: String?
        public var authorId: Int64?
        public var ownerId: Int64?
        public var folderId: Int64?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?

        public init(
            title: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            jsonBlocks: [JSON]? = nil,
            locale: String? = nil,
            authorId: Int64? = nil,
            ownerId: Int64? = nil,
            folderId: Int64? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil
        ) {
            self.title = title
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.jsonBlocks = jsonBlocks
            self.locale = locale
            self.authorId = authorId
            self.ownerId = ownerId
            self.folderId = folderId
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
        }
    }
}
