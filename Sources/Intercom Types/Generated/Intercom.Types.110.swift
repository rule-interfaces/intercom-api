public import Intercom_Types_1
public import JSON

extension Intercom {
    public enum ContentSearchResult: Hashable, Sendable, JSON.Coded {
        indirect case contentSearchDefaultItem(Intercom.ContentSearchDefaultItem)
        indirect case contentSearchArticleItem(Intercom.ContentSearchArticleItem)
        case other(JSON)
    }
}

extension Intercom.ContentSearchResult {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("article") { return .contentSearchArticleItem(try Intercom.ContentSearchArticleItem.coder.parse(json: json)) }
                if json.isObject
                    && (json["type"] == .string("content_snippet")
                        || json["type"] == .string("external_content")
                        || json["type"] == .string("file_source_content")
                        || json["type"] == .string("internal_article"))
                {
                    return .contentSearchDefaultItem(try Intercom.ContentSearchDefaultItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contentSearchDefaultItem(let value): try Intercom.ContentSearchDefaultItem.coder.json(value)
                case .contentSearchArticleItem(let value): try Intercom.ContentSearchArticleItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
