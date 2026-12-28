public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentSnippets: ContentSnippets.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts2.ContentSnippets.Tags { get }
            func list(_ query: IntercomContracts2.ContentSnippets.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ContentSnippetList
            func create(_ request: IntercomContracts2.ContentSnippets.Request.Create) async throws(Intercom.Failure) -> Intercom.ContentSnippet
            func get(contentSnippetId: String) async throws(Intercom.Failure) -> Intercom.ContentSnippet
            func update(contentSnippetId: String, _ request: IntercomContracts2.ContentSnippets.Request.Update) async throws(Intercom.Failure) -> Intercom.ContentSnippet
            func delete(contentSnippetId: String) async throws(Intercom.Failure)
        }
    }
}

extension IntercomContracts2.ContentSnippets: HTTP.Interface {}

extension IntercomContracts2.ContentSnippets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "content_snippets"
        HTTP.Query.form(IntercomContracts2.ContentSnippets.Request.ListQuery.self)
    }
}

extension IntercomContracts2.ContentSnippets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "content_snippets"
        HTTP.Body.json(IntercomContracts2.ContentSnippets.Request.Create.self)
    }
}

extension IntercomContracts2.ContentSnippets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "content_snippets"
        \.contentSnippetId
    }
}

extension IntercomContracts2.ContentSnippets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "content_snippets"
        \.contentSnippetId
        HTTP.Body.json(IntercomContracts2.ContentSnippets.Request.Update.self)
    }
}

extension IntercomContracts2.ContentSnippets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "content_snippets"
        \.contentSnippetId
    }
}

extension IntercomContracts2.ContentSnippets {
    public enum Request {}
}

extension IntercomContracts2.ContentSnippets.Request {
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

extension IntercomContracts2.ContentSnippets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var jsonBlocks: [JSON]?
        public var bodyMarkdown: String?
        public var locale: String?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?

        public init(
            title: String,
            jsonBlocks: [JSON]? = nil,
            bodyMarkdown: String? = nil,
            locale: String? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil
        ) {
            self.title = title
            self.jsonBlocks = jsonBlocks
            self.bodyMarkdown = bodyMarkdown
            self.locale = locale
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
        }
    }
}

extension IntercomContracts2.ContentSnippets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var jsonBlocks: [JSON]?
        public var bodyMarkdown: String?
        public var locale: String?
        public var audienceIds: [Int64]?
        public var aiChatbotAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?

        public init(
            title: String? = nil,
            jsonBlocks: [JSON]? = nil,
            bodyMarkdown: String? = nil,
            locale: String? = nil,
            audienceIds: [Int64]? = nil,
            aiChatbotAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil
        ) {
            self.title = title
            self.jsonBlocks = jsonBlocks
            self.bodyMarkdown = bodyMarkdown
            self.locale = locale
            self.audienceIds = audienceIds
            self.aiChatbotAvailability = aiChatbotAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
        }
    }
}
