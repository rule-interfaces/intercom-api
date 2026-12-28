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

extension IntercomContracts1.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(_ query: IntercomContracts1.Articles.Search.Request.GetQuery) async throws(Intercom.Failure) -> Intercom.ArticleSearchResponse
        }
    }
}

extension IntercomContracts1.Articles.Search: HTTP.Interface {}

extension IntercomContracts1.Articles.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "articles/search"
        HTTP.Query.form(IntercomContracts1.Articles.Search.Request.GetQuery.self)
    }
}

extension IntercomContracts1.Articles.Search {
    public enum Request {}
}

extension IntercomContracts1.Articles.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var phrase: String?
        public var state: IntercomContracts1.Articles.Search.Request.GetQuery.State?
        public var helpCenterId: Int64?
        public var highlight: Bool?
        public var locale: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(
            phrase: String? = nil,
            state: IntercomContracts1.Articles.Search.Request.GetQuery.State? = nil,
            helpCenterId: Int64? = nil,
            highlight: Bool? = nil,
            locale: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil
        ) {
            self.phrase = phrase
            self.state = state
            self.helpCenterId = helpCenterId
            self.highlight = highlight
            self.locale = locale
            self.page = page
            self.perPage = perPage
        }
    }
}

extension IntercomContracts1.Articles.Search.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension IntercomContracts1.Articles.Search.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published
        case draft
        case all
    }
}
