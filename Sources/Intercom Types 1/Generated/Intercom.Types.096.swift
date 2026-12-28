public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleSearchHighlights: Hashable, Sendable, JSON.Coded {
        public var articleId: String?
        public var highlightedTitle: [Intercom.ArticleSearchHighlights.HighlightedTitle]?
        public var highlightedSummary: [[Intercom.ArticleSearchHighlights.HighlightedSummary]]?

        public init(
            articleId: String? = nil,
            highlightedTitle: [Intercom.ArticleSearchHighlights.HighlightedTitle]? = nil,
            highlightedSummary: [[Intercom.ArticleSearchHighlights.HighlightedSummary]]? = nil
        ) {
            self.articleId = articleId
            self.highlightedTitle = highlightedTitle
            self.highlightedSummary = highlightedSummary
        }
    }
}

extension Intercom.ArticleSearchHighlights.HighlightedTitle.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "highlight": .highlight
            case "plain": .plain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highlight: "highlight"
        case .plain: "plain"
        case .other(let value): value
        }
    }
}

extension Intercom.ArticleSearchHighlights.HighlightedTitle {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highlight
        case plain
        case other(String)
    }
}

extension Intercom.ArticleSearchHighlights.HighlightedSummary.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "highlight": .highlight
            case "plain": .plain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highlight: "highlight"
        case .plain: "plain"
        case .other(let value): value
        }
    }
}

extension Intercom.ArticleSearchHighlights.HighlightedSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highlight
        case plain
        case other(String)
    }
}

extension Intercom.ArticleSearchHighlights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedTitle: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ArticleSearchHighlights.HighlightedTitle.TypeValue?
        public var text: String?

        public init(type: Intercom.ArticleSearchHighlights.HighlightedTitle.TypeValue? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}

extension Intercom.ArticleSearchHighlights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedSummary: Hashable, Sendable, JSON.Coded {
        public var type: Intercom.ArticleSearchHighlights.HighlightedSummary.TypeValue?
        public var text: String?

        public init(type: Intercom.ArticleSearchHighlights.HighlightedSummary.TypeValue? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}
