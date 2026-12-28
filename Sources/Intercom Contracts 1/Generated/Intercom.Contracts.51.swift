public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts1.InternalArticles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts1.InternalArticles.Search.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.InternalArticleSearchResponse
        }
    }
}

extension IntercomContracts1.InternalArticles.Search: HTTP.Interface {}

extension IntercomContracts1.InternalArticles.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "internal_articles/search"
        HTTP.Query.form(IntercomContracts1.InternalArticles.Search.Request.ListQuery.self)
    }
}

extension IntercomContracts1.InternalArticles.Search {
    public enum Request {}
}

extension IntercomContracts1.InternalArticles.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var folderId: Int64?
        public var page: Int64?
        public var perPage: Int64?

        public init(folderId: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.folderId = folderId
            self.page = page
            self.perPage = perPage
        }
    }
}
