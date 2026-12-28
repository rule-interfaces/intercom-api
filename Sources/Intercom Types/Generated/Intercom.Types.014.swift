public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleSearchResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var totalCount: Int64?
        public var data: Intercom.ArticleSearchResponse.Data?
        public var pages: Intercom.PagesLink?

        public init(type: String? = nil, totalCount: Int64? = nil, data: Intercom.ArticleSearchResponse.Data? = nil, pages: Intercom.PagesLink? = nil) {
            self.type = type
            self.totalCount = totalCount
            self.data = data
            self.pages = pages
        }
    }
}

extension Intercom.ArticleSearchResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var articles: [Intercom.Article]?
        public var highlights: [Intercom.ArticleSearchHighlights]?

        public init(articles: [Intercom.Article]? = nil, highlights: [Intercom.ArticleSearchHighlights]? = nil) {
            self.articles = articles
            self.highlights = highlights
        }
    }
}
