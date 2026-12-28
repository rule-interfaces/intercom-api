public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationScorecard: Hashable, Sendable, JSON.Coded {
        public var scorecardId: String?
        public var name: String?
        public var scorecardType: String?
        public var passed: Bool?
        public var score: Double?
        public var aiScore: Double?
        public var evaluatedAt: Int64?
        public var reviewedTeammate: Intercom.ConversationScorecardReviewedTeammate?
        public var reviewId: String?
        public var reviewer: Intercom.ConversationScorecardReviewer?
        public var reviewStatus: Intercom.ConversationScorecard.ReviewStatus?
        public var submittedBy: Intercom.ConversationScorecardSubmittedBy?
        public var revisedBy: Intercom.ConversationScorecardRevisedBy?
        public var notes: [Intercom.ConversationScorecardNote]?
        public var evaluators: [Intercom.ConversationScorecardEvaluator]?

        public init(
            scorecardId: String? = nil,
            name: String? = nil,
            scorecardType: String? = nil,
            passed: Bool? = nil,
            score: Double? = nil,
            aiScore: Double? = nil,
            evaluatedAt: Int64? = nil,
            reviewedTeammate: Intercom.ConversationScorecardReviewedTeammate? = nil,
            reviewId: String? = nil,
            reviewer: Intercom.ConversationScorecardReviewer? = nil,
            reviewStatus: Intercom.ConversationScorecard.ReviewStatus? = nil,
            submittedBy: Intercom.ConversationScorecardSubmittedBy? = nil,
            revisedBy: Intercom.ConversationScorecardRevisedBy? = nil,
            notes: [Intercom.ConversationScorecardNote]? = nil,
            evaluators: [Intercom.ConversationScorecardEvaluator]? = nil
        ) {
            self.scorecardId = scorecardId
            self.name = name
            self.scorecardType = scorecardType
            self.passed = passed
            self.score = score
            self.aiScore = aiScore
            self.evaluatedAt = evaluatedAt
            self.reviewedTeammate = reviewedTeammate
            self.reviewId = reviewId
            self.reviewer = reviewer
            self.reviewStatus = reviewStatus
            self.submittedBy = submittedBy
            self.revisedBy = revisedBy
            self.notes = notes
            self.evaluators = evaluators
        }
    }
}

extension Intercom.ConversationScorecard.ReviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unreviewed": .unreviewed
            case "submitted": .submitted
            case "passed_review": .passedReview
            case "needs_fix": .needsFix
            case "wont_fix": .wontFix
            case "fix_complete": .fixComplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unreviewed: "unreviewed"
        case .submitted: "submitted"
        case .passedReview: "passed_review"
        case .needsFix: "needs_fix"
        case .wontFix: "wont_fix"
        case .fixComplete: "fix_complete"
        case .other(let value): value
        }
    }
}

extension Intercom.ConversationScorecard {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unreviewed
        case submitted
        case passedReview
        case needsFix
        case wontFix
        case fixComplete
        case other(String)
    }
}
