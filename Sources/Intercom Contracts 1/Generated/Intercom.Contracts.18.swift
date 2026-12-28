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
import JSON

extension IntercomContracts1.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(articleId: Int64, _ query: IntercomContracts1.Articles.Versions.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.ArticleVersionList
            func get(articleId: Int64, id: String, _ query: IntercomContracts1.Articles.Versions.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.ArticleVersion
        }
    }
}

extension IntercomContracts1.Articles.Versions: HTTP.Interface {}

extension IntercomContracts1.Articles.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "articles"
        \.articleId
        "versions"
        HTTP.Query.form(IntercomContracts1.Articles.Versions.Request.ListQuery.self)
    }
}

extension IntercomContracts1.Articles.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "articles"
        \.articleId
        "versions"
        \.id
        HTTP.Query.form(IntercomContracts1.Articles.Versions.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Articles.Versions {
    public enum Request {}
}

extension IntercomContracts1.Articles.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var locale: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, locale: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.locale = locale
        }
    }
}

extension IntercomContracts1.Articles.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}
