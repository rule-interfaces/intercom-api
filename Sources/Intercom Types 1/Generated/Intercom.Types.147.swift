public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSearchDefaultItem: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ContentSearchDefaultItem.TypeValue
        public var id: String?
        public var title: String?

        public init(type: Intercom.ContentSearchDefaultItem.TypeValue, id: String? = nil, title: String? = nil) {
            self.type = type
            self.id = id
            self.title = title
        }
    }
}

extension Intercom.ContentSearchDefaultItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content_snippet": .contentSnippet
            case "external_content": .externalContent
            case "file_source_content": .fileSourceContent
            case "internal_article": .internalArticle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentSnippet: "content_snippet"
        case .externalContent: "external_content"
        case .fileSourceContent: "file_source_content"
        case .internalArticle: "internal_article"
        case .other(let value): value
        }
    }
}

extension Intercom.ContentSearchDefaultItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentSnippet
        case externalContent
        case fileSourceContent
        case internalArticle
        case other(String)
    }
}
