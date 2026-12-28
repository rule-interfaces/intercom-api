public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalPages: ExternalPages.Interface, Sendable {
        public protocol Interface {
            var tags: IntercomContracts1.Ai.ExternalPages.Tags { get }
            func list(_ query: IntercomContracts1.Ai.ExternalPages.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ExternalPagesList
            func create(_ request: IntercomContracts1.Ai.ExternalPages.Request.Create) async throws(Intercom.Failure) -> Intercom.ExternalPage
            func get(externalPageId: String) async throws(Intercom.Failure) -> Intercom.ExternalPage
            func update(externalPageId: String, _ request: IntercomContracts1.Ai.ExternalPages.Request.Update) async throws(Intercom.Failure) -> Intercom.ExternalPage
            func delete(externalPageId: String) async throws(Intercom.Failure) -> Intercom.ExternalPage
        }
    }
}

extension IntercomContracts1.Ai.ExternalPages: HTTP.Interface {}

extension IntercomContracts1.Ai.ExternalPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai/external_pages"
        HTTP.Query.form(IntercomContracts1.Ai.ExternalPages.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Ai.ExternalPages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai/external_pages"
        HTTP.Body.json(IntercomContracts1.Ai.ExternalPages.Request.Create.self)
    }
}

extension IntercomContracts1.Ai.ExternalPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai/external_pages"
        \.externalPageId
    }
}

extension IntercomContracts1.Ai.ExternalPages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ai/external_pages"
        \.externalPageId
        HTTP.Body.json(IntercomContracts1.Ai.ExternalPages.Request.Update.self)
    }
}

extension IntercomContracts1.Ai.ExternalPages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai/external_pages"
        \.externalPageId
    }
}

extension IntercomContracts1.Ai.ExternalPages {
    public enum Request {}
}

extension IntercomContracts1.Ai.ExternalPages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var sourceId: Int64?
        public var externalId: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, sourceId: Int64? = nil, externalId: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.sourceId = sourceId
            self.externalId = externalId
        }
    }
}

extension IntercomContracts1.Ai.ExternalPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var html: String
        public var locale: String
        public var sourceId: Int64
        public var externalId: String
        public var url: String?
        public var aiAgentAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var audienceIds: [Int64]?

        public init(
            title: String,
            html: String,
            locale: String,
            sourceId: Int64,
            externalId: String,
            url: String? = nil,
            aiAgentAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            audienceIds: [Int64]? = nil
        ) {
            self.title = title
            self.html = html
            self.locale = locale
            self.sourceId = sourceId
            self.externalId = externalId
            self.url = url
            self.aiAgentAvailability = aiAgentAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.audienceIds = audienceIds
        }
    }
}

extension IntercomContracts1.Ai.ExternalPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var html: String
        public var locale: String
        public var sourceId: Int64
        public var externalId: String
        public var url: String?
        public var aiAgentAvailability: Bool?
        public var aiCopilotAvailability: Bool?
        public var aiSalesAgentAvailability: Bool?
        public var audienceIds: [Int64]?

        public init(
            title: String,
            html: String,
            locale: String,
            sourceId: Int64,
            externalId: String,
            url: String? = nil,
            aiAgentAvailability: Bool? = nil,
            aiCopilotAvailability: Bool? = nil,
            aiSalesAgentAvailability: Bool? = nil,
            audienceIds: [Int64]? = nil
        ) {
            self.title = title
            self.html = html
            self.locale = locale
            self.sourceId = sourceId
            self.externalId = externalId
            self.url = url
            self.aiAgentAvailability = aiAgentAvailability
            self.aiCopilotAvailability = aiCopilotAvailability
            self.aiSalesAgentAvailability = aiSalesAgentAvailability
            self.audienceIds = audienceIds
        }
    }
}
