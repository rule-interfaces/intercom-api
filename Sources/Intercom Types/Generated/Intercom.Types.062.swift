public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conversation: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var title: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var waitingSince: Int64?
        public var snoozedUntil: Int64?
        public var open: Bool?
        public var state: Intercom.Conversation.State?
        public var read: Bool?
        public var priority: Intercom.Conversation.Priority?
        public var adminAssigneeId: Int64?
        public var teamAssigneeId: Int64?
        public var company: Intercom.Company?
        public var tags: Intercom.Tags?
        public var conversationRating: Intercom.ConversationRating?
        public var source: Intercom.ConversationSource?
        public var contacts: Intercom.ConversationContacts?
        public var teammates: Intercom.ConversationTeammates?
        public var customAttributes: Intercom.CustomAttributes?
        public var firstContactReply: Intercom.ConversationFirstContactReply?
        public var slaApplied: Intercom.SlaApplied?
        public var statistics: Intercom.ConversationStatistics?
        public var conversationParts: Intercom.ConversationParts?
        public var linkedObjects: Intercom.LinkedObjectList?
        public var aiAgentParticipated: Bool?
        public var aiAgent: Intercom.AiAgent?
        public var salesAgentParticipated: Bool?
        public var salesAgent: Intercom.SalesAgent?
        public var channel: Intercom.Conversation.Channel?
        public var externalReferences: [Intercom.ConversationExternalReference]?
        public var monitorEvaluations: [Intercom.ConversationMonitorEvaluation]?
        public var scorecards: [Intercom.ConversationScorecard]?

        @inline(never)
        public init(
            type: String? = nil,
            id: String? = nil,
            title: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            waitingSince: Int64? = nil,
            snoozedUntil: Int64? = nil,
            open: Bool? = nil,
            state: Intercom.Conversation.State? = nil,
            read: Bool? = nil,
            priority: Intercom.Conversation.Priority? = nil,
            adminAssigneeId: Int64? = nil,
            teamAssigneeId: Int64? = nil,
            company: Intercom.Company? = nil,
            tags: Intercom.Tags? = nil,
            conversationRating: Intercom.ConversationRating? = nil,
            source: Intercom.ConversationSource? = nil,
            contacts: Intercom.ConversationContacts? = nil,
            teammates: Intercom.ConversationTeammates? = nil,
            customAttributes: Intercom.CustomAttributes? = nil,
            firstContactReply: Intercom.ConversationFirstContactReply? = nil,
            slaApplied: Intercom.SlaApplied? = nil,
            statistics: Intercom.ConversationStatistics? = nil,
            conversationParts: Intercom.ConversationParts? = nil,
            linkedObjects: Intercom.LinkedObjectList? = nil,
            aiAgentParticipated: Bool? = nil,
            aiAgent: Intercom.AiAgent? = nil,
            salesAgentParticipated: Bool? = nil,
            salesAgent: Intercom.SalesAgent? = nil,
            channel: Intercom.Conversation.Channel? = nil,
            externalReferences: [Intercom.ConversationExternalReference]? = nil,
            monitorEvaluations: [Intercom.ConversationMonitorEvaluation]? = nil,
            scorecards: [Intercom.ConversationScorecard]? = nil
        ) {
            self.type = type
            self.id = id
            self.title = title
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.waitingSince = waitingSince
            self.snoozedUntil = snoozedUntil
            self.open = open
            self.state = state
            self.read = read
            self.priority = priority
            self.adminAssigneeId = adminAssigneeId
            self.teamAssigneeId = teamAssigneeId
            self.company = company
            self.tags = tags
            self.conversationRating = conversationRating
            self.source = source
            self.contacts = contacts
            self.teammates = teammates
            self.customAttributes = customAttributes
            self.firstContactReply = firstContactReply
            self.slaApplied = slaApplied
            self.statistics = statistics
            self.conversationParts = conversationParts
            self.linkedObjects = linkedObjects
            self.aiAgentParticipated = aiAgentParticipated
            self.aiAgent = aiAgent
            self.salesAgentParticipated = salesAgentParticipated
            self.salesAgent = salesAgent
            self.channel = channel
            self.externalReferences = externalReferences
            self.monitorEvaluations = monitorEvaluations
            self.scorecards = scorecards
        }
    }
}

extension Intercom.Conversation.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            case "snoozed": .snoozed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .snoozed: "snoozed"
        case .other(let value): value
        }
    }
}

extension Intercom.Conversation.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension Intercom.Conversation {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case snoozed
        case other(String)
    }
}

extension Intercom.Conversation {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension Intercom.Conversation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Channel: Hashable, Sendable, JSON.Coded {
        public var initial: String?
        public var current: String?

        public init(initial: String? = nil, current: String? = nil) {
            self.initial = initial
            self.current = current
        }
    }
}
