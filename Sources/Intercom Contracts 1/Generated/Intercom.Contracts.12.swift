public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Ai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiTemplateSources: ApiTemplateSources.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Ai.ApiTemplateSources.Request.Create) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource
            func get(id: String) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource
            func update(id: String, _ request: IntercomContracts1.Ai.ApiTemplateSources.Request.Update) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource
            func sync(id: String) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource
        }
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources: HTTP.Interface {}

extension IntercomContracts1.Ai.ApiTemplateSources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai/api_template_sources"
        HTTP.Body.json(IntercomContracts1.Ai.ApiTemplateSources.Request.Create.self)
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai/api_template_sources"
        \.id
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ai/api_template_sources"
        \.id
        HTTP.Body.json(IntercomContracts1.Ai.ApiTemplateSources.Request.Update.self)
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources.Sync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai/api_template_sources"
        \.id
        "sync"
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources {
    public enum Request {}
}

extension IntercomContracts1.Ai.ApiTemplateSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var template: Intercom.ApiTemplate
        public var authToken: String

        public init(template: Intercom.ApiTemplate, authToken: String) {
            self.template = template
            self.authToken = authToken
        }
    }
}

extension IntercomContracts1.Ai.ApiTemplateSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var template: Intercom.ApiTemplate?
        public var authToken: String?

        public init(template: Intercom.ApiTemplate? = nil, authToken: String? = nil) {
            self.template = template
            self.authToken = authToken
        }
    }
}
