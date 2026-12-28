public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgent: Hashable, Sendable, JSON.Coded {
        public var sourceType: Intercom.AiAgent.SourceType?
        public var sourceTitle: String?
        public var lastAnswerType: Intercom.AiAgent.LastAnswerType?
        public var resolutionState: Intercom.AiAgent.ResolutionState?
        public var rating: Int64?
        public var ratingRemark: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var contentSources: Intercom.ContentSourcesList?

        public init(
            sourceType: Intercom.AiAgent.SourceType? = nil,
            sourceTitle: String? = nil,
            lastAnswerType: Intercom.AiAgent.LastAnswerType? = nil,
            resolutionState: Intercom.AiAgent.ResolutionState? = nil,
            rating: Int64? = nil,
            ratingRemark: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            contentSources: Intercom.ContentSourcesList? = nil
        ) {
            self.sourceType = sourceType
            self.sourceTitle = sourceTitle
            self.lastAnswerType = lastAnswerType
            self.resolutionState = resolutionState
            self.rating = rating
            self.ratingRemark = ratingRemark
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.contentSources = contentSources
        }
    }
}

extension Intercom.AiAgent.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "essentials_plan_setup": .essentialsPlanSetup
            case "profile": .profile
            case "workflow": .workflow
            case "workflow_preview": .workflowPreview
            case "fin_preview": .finPreview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .essentialsPlanSetup: "essentials_plan_setup"
        case .profile: "profile"
        case .workflow: "workflow"
        case .workflowPreview: "workflow_preview"
        case .finPreview: "fin_preview"
        case .other(let value): value
        }
    }
}

extension Intercom.AiAgent.LastAnswerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_answer": .aiAnswer
            case "custom_answer": .customAnswer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiAnswer: "ai_answer"
        case .customAnswer: "custom_answer"
        case .other(let value): value
        }
    }
}

extension Intercom.AiAgent.ResolutionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assumed_resolution": .assumedResolution
            case "confirmed_resolution": .confirmedResolution
            case "escalated": .escalated
            case "negative_feedback": .negativeFeedback
            case "procedure_handoff": .procedureHandoff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assumedResolution: "assumed_resolution"
        case .confirmedResolution: "confirmed_resolution"
        case .escalated: "escalated"
        case .negativeFeedback: "negative_feedback"
        case .procedureHandoff: "procedure_handoff"
        case .other(let value): value
        }
    }
}

extension Intercom.AiAgent {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case essentialsPlanSetup
        case profile
        case workflow
        case workflowPreview
        case finPreview
        case other(String)
    }
}

extension Intercom.AiAgent {
    public enum LastAnswerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiAnswer
        case customAnswer
        case other(String)
    }
}

extension Intercom.AiAgent {
    public enum ResolutionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assumedResolution
        case confirmedResolution
        case escalated
        case negativeFeedback
        case procedureHandoff
        case other(String)
    }
}
