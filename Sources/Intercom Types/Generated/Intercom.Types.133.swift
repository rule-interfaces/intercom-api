public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSearchArticleItem: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.ContentSearchArticleItem.TypeValue
        public var id: String?
        public var title: String?
        public var contents: [Intercom.ContentSearchArticleContentItem]?

        public init(id: String? = nil, title: String? = nil, contents: [Intercom.ContentSearchArticleContentItem]? = nil) {
            self.id = id
            self.title = title
            self.contents = contents
            self.type = .article
        }

        private init(type: Intercom.ContentSearchArticleItem.TypeValue, id: String?, title: String?, contents: [Intercom.ContentSearchArticleContentItem]?) {
            self.type = type
            self.id = id
            self.title = title
            self.contents = contents
        }
    }
}

extension Intercom.ContentSearchArticleItem.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ContentSearchArticleItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case article
    }
}
