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

extension IntercomContracts2.News.Newsfeeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(newsfeedId: String, _ query: IntercomContracts2.News.Newsfeeds.Items.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.PaginatedResponse
        }
    }
}

extension IntercomContracts2.News.Newsfeeds.Items: HTTP.Interface {}

extension IntercomContracts2.News.Newsfeeds.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "news/newsfeeds"
        \.newsfeedId
        "items"
        HTTP.Query.form(IntercomContracts2.News.Newsfeeds.Items.Request.ListQuery.self)
    }
}

extension IntercomContracts2.News.Newsfeeds.Items {
    public enum Request {}
}

extension IntercomContracts2.News.Newsfeeds.Items.Request {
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
