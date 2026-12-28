import Coder_Macros
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleStatistics: Hashable, Sendable, JSON.Coded {
        @Absent(Intercom.ArticleStatistics.TypeValue.articleStatistics)
        public let type: Intercom.ArticleStatistics.TypeValue
        public var views: Int64?
        public var conversations: Int64?
        public var reactions: Int64?
        public var happyReactionPercentage: Double?
        public var neutralReactionPercentage: Double?
        public var sadReactionPercentage: Double?
        public var finInvolvements: Int64?
        public var finResolutions: Int64?
        public var finResolutionRate: Double?

        public init(
            views: Int64? = nil,
            conversations: Int64? = nil,
            reactions: Int64? = nil,
            happyReactionPercentage: Double? = nil,
            neutralReactionPercentage: Double? = nil,
            sadReactionPercentage: Double? = nil,
            finInvolvements: Int64? = nil,
            finResolutions: Int64? = nil,
            finResolutionRate: Double? = nil
        ) {
            self.views = views
            self.conversations = conversations
            self.reactions = reactions
            self.happyReactionPercentage = happyReactionPercentage
            self.neutralReactionPercentage = neutralReactionPercentage
            self.sadReactionPercentage = sadReactionPercentage
            self.finInvolvements = finInvolvements
            self.finResolutions = finResolutions
            self.finResolutionRate = finResolutionRate
            self.type = .articleStatistics
        }

        private init(
            type: Intercom.ArticleStatistics.TypeValue,
            views: Int64?,
            conversations: Int64?,
            reactions: Int64?,
            happyReactionPercentage: Double?,
            neutralReactionPercentage: Double?,
            sadReactionPercentage: Double?,
            finInvolvements: Int64?,
            finResolutions: Int64?,
            finResolutionRate: Double?
        ) {
            self.type = type
            self.views = views
            self.conversations = conversations
            self.reactions = reactions
            self.happyReactionPercentage = happyReactionPercentage
            self.neutralReactionPercentage = neutralReactionPercentage
            self.sadReactionPercentage = sadReactionPercentage
            self.finInvolvements = finInvolvements
            self.finResolutions = finResolutions
            self.finResolutionRate = finResolutionRate
        }
    }
}

extension Intercom.ArticleStatistics.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.ArticleStatistics {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case articleStatistics = "article_statistics"
    }
}
