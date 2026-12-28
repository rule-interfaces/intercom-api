public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var pages: Intercom.PagesLink?
        public var totalCount: Int64?
        public var data: [Intercom.PaginatedResponse.Data]?

        public init(type: String? = nil, pages: Intercom.PagesLink? = nil, totalCount: Int64? = nil, data: [Intercom.PaginatedResponse.Data]? = nil) {
            self.type = type
            self.pages = pages
            self.totalCount = totalCount
            self.data = data
        }
    }
}

extension Intercom.PaginatedResponse.Data {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Intercom.has(json, ["title"]) { return .newsItem(try Intercom.NewsItem.coder.parse(json: json)) }
                if json.isObject && Intercom.has(json, ["name"]) { return .newsfeed(try Intercom.Newsfeed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .newsItem(let value): try Intercom.NewsItem.coder.json(value)
                case .newsfeed(let value): try Intercom.Newsfeed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.PaginatedResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case newsItem(Intercom.NewsItem)
        indirect case newsfeed(Intercom.Newsfeed)
        case other(JSON)
    }
}
