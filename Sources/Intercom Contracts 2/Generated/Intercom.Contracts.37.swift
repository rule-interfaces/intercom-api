public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension IntercomContracts2.News {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NewsItems: NewsItems.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts2.News.NewsItems.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.PaginatedResponse
            func create(_ request: IntercomContracts2.News.NewsItems.Request.Create) async throws(Intercom.Failure) -> Intercom.NewsItem
            func get(newsItemId: Int64) async throws(Intercom.Failure) -> Intercom.NewsItem
            func update(newsItemId: Int64, _ request: IntercomContracts2.News.NewsItems.Request.Update) async throws(Intercom.Failure) -> Intercom.NewsItem
            func delete(newsItemId: Int64) async throws(Intercom.Failure) -> Intercom.DeletedObject
        }
    }
}

extension IntercomContracts2.News.NewsItems: HTTP.Interface {}

extension IntercomContracts2.News.NewsItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "news/news_items"
        HTTP.Query.form(IntercomContracts2.News.NewsItems.Request.ListQuery.self)
    }
}

extension IntercomContracts2.News.NewsItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "news/news_items"
        HTTP.Body.json(IntercomContracts2.News.NewsItems.Request.Create.self)
    }
}

extension IntercomContracts2.News.NewsItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "news/news_items"
        \.newsItemId
    }
}

extension IntercomContracts2.News.NewsItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "news/news_items"
        \.newsItemId
        HTTP.Body.json(IntercomContracts2.News.NewsItems.Request.Update.self)
    }
}

extension IntercomContracts2.News.NewsItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "news/news_items"
        \.newsItemId
    }
}

extension IntercomContracts2.News.NewsItems {
    public enum Request {}
}

extension IntercomContracts2.News.NewsItems.Request {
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

extension IntercomContracts2.News.NewsItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var senderId: Int64
        public var body: String?
        public var state: IntercomContracts2.News.NewsItems.Request.Create.State?
        public var deliverSilently: Bool?
        public var labels: [String]?
        public var coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reactions: [String]?
        public var newsfeedAssignments: [Intercom.NewsfeedAssignment]?

        public init(
            title: String,
            senderId: Int64,
            body: String? = nil,
            state: IntercomContracts2.News.NewsItems.Request.Create.State? = nil,
            deliverSilently: Bool? = nil,
            labels: [String]? = nil,
            coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reactions: [String]? = nil,
            newsfeedAssignments: [Intercom.NewsfeedAssignment]? = nil
        ) {
            self.title = title
            self.senderId = senderId
            self.body = body
            self.state = state
            self.deliverSilently = deliverSilently
            self.labels = labels
            self.coverImageUrl = coverImageUrl
            self.reactions = reactions
            self.newsfeedAssignments = newsfeedAssignments
        }
    }
}

extension IntercomContracts2.News.NewsItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var senderId: Int64
        public var title: String?
        public var body: String?
        public var state: IntercomContracts2.News.NewsItems.Request.Update.State?
        public var deliverSilently: Bool?
        public var labels: [String]?
        public var coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var reactions: [String]?
        public var newsfeedAssignments: [Intercom.NewsfeedAssignment]?

        public init(
            senderId: Int64,
            title: String? = nil,
            body: String? = nil,
            state: IntercomContracts2.News.NewsItems.Request.Update.State? = nil,
            deliverSilently: Bool? = nil,
            labels: [String]? = nil,
            coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reactions: [String]? = nil,
            newsfeedAssignments: [Intercom.NewsfeedAssignment]? = nil
        ) {
            self.senderId = senderId
            self.title = title
            self.body = body
            self.state = state
            self.deliverSilently = deliverSilently
            self.labels = labels
            self.coverImageUrl = coverImageUrl
            self.reactions = reactions
            self.newsfeedAssignments = newsfeedAssignments
        }
    }
}

extension IntercomContracts2.News.NewsItems.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.News.NewsItems.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}

extension IntercomContracts2.News.NewsItems.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension IntercomContracts2.News.NewsItems.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case live
        case other(String)
    }
}
