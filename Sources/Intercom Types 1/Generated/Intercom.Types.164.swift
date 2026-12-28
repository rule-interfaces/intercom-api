public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSearchArticleContentItem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var title: String?
        public var locale: String?

        public init(type: String? = nil, id: String? = nil, title: String? = nil, locale: String? = nil) {
            self.type = type
            self.id = id
            self.title = title
            self.locale = locale
        }
    }
}
