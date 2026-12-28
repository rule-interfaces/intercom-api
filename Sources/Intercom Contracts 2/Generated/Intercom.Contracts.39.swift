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

extension IntercomContracts2.News {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Newsfeeds: Newsfeeds.Interface, Sendable {
        public protocol Interface {
            var items: IntercomContracts2.News.Newsfeeds.Items { get }
            func list(_ query: IntercomContracts2.News.Newsfeeds.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.PaginatedResponse
            func get(newsfeedId: String) async throws(Intercom.Failure) -> Intercom.Newsfeed
        }
    }
}

extension IntercomContracts2.News.Newsfeeds: HTTP.Interface {}

extension IntercomContracts2.News.Newsfeeds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "news/newsfeeds"
        HTTP.Query.form(IntercomContracts2.News.Newsfeeds.Request.ListQuery.self)
    }
}

extension IntercomContracts2.News.Newsfeeds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "news/newsfeeds"
        \.newsfeedId
    }
}

extension IntercomContracts2.News.Newsfeeds {
    public enum Request {}
}

extension IntercomContracts2.News.Newsfeeds.Request {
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
