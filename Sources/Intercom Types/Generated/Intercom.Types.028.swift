public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalArticleSearchResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var totalCount: Int64?
        public var internalArticles: [Intercom.InternalArticle]?
        public var pages: Intercom.PagesLink?

        public init(type: String? = nil, totalCount: Int64? = nil, internalArticles: [Intercom.InternalArticle]? = nil, pages: Intercom.PagesLink? = nil) {
            self.type = type
            self.totalCount = totalCount
            self.internalArticles = internalArticles
            self.pages = pages
        }
    }
}
