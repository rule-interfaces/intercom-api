public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleVersion: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var articleId: String?
        public var title: String?
        public var description: String?
        public var body: String?
        public var bodyMarkdown: String?
        public var authorId: String?
        public var createdById: String?
        public var createdVia: String?
        public var fromVersionId: String?
        public var state: Intercom.ArticleVersion.State?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            type: String? = nil,
            id: String? = nil,
            articleId: String? = nil,
            title: String? = nil,
            description: String? = nil,
            body: String? = nil,
            bodyMarkdown: String? = nil,
            authorId: String? = nil,
            createdById: String? = nil,
            createdVia: String? = nil,
            fromVersionId: String? = nil,
            state: Intercom.ArticleVersion.State? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.type = type
            self.id = id
            self.articleId = articleId
            self.title = title
            self.description = description
            self.body = body
            self.bodyMarkdown = bodyMarkdown
            self.authorId = authorId
            self.createdById = createdById
            self.createdVia = createdVia
            self.fromVersionId = fromVersionId
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Intercom.ArticleVersion.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Intercom.ArticleVersion {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case draft
        case other(String)
    }
}
