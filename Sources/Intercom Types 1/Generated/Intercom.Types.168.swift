public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSource: Hashable, Sendable, JSON.Coded {
        public var contentType: Intercom.ContentSource.ContentType?
        public var url: String?
        public var title: String?
        public var locale: String?

        public init(contentType: Intercom.ContentSource.ContentType? = nil, url: String? = nil, title: String? = nil, locale: String? = nil) {
            self.contentType = contentType
            self.url = url
            self.title = title
            self.locale = locale
        }
    }
}

extension Intercom.ContentSource.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "article": .article
            case "external_content": .externalContent
            case "content_snippet": .contentSnippet
            case "workflow_connector_action": .workflowConnectorAction
            case "internal_article": .internalArticle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .article: "article"
        case .externalContent: "external_content"
        case .contentSnippet: "content_snippet"
        case .workflowConnectorAction: "workflow_connector_action"
        case .internalArticle: "internal_article"
        case .other(let value): value
        }
    }
}

extension Intercom.ContentSource {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case article
        case externalContent
        case contentSnippet
        case workflowConnectorAction
        case internalArticle
        case other(String)
    }
}
