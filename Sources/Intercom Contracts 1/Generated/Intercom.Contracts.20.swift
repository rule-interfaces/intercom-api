public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Articles.Draft {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func create(articleId: Int64, _ request: IntercomContracts1.Articles.Draft.Publish.Request.Create) async throws(Intercom.Failure) -> Intercom.Article
        }
    }
}

extension IntercomContracts1.Articles.Draft.Publish: HTTP.Interface {}

extension IntercomContracts1.Articles.Draft.Publish.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "articles"
        \.articleId
        "draft/publish"
        HTTP.Body.json(IntercomContracts1.Articles.Draft.Publish.Request.Create.self)
    }
}

extension IntercomContracts1.Articles.Draft.Publish {
    public enum Request {}
}

extension IntercomContracts1.Articles.Draft.Publish.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var locales: [String]?
        public var authorId: Int64?

        public init(locales: [String]? = nil, authorId: Int64? = nil) {
            self.locales = locales
            self.authorId = authorId
        }
    }
}
