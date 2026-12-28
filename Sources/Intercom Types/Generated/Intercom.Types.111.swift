public import Intercom_Types_1
public import JSON
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationListItem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var title: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var waitingSince: Int64?
        public var snoozedUntil: Int64?
        public var open: Bool?
        public var state: Intercom.ConversationListItem.State?
        public var read: Bool?
        public var priority: Intercom.ConversationListItem.Priority?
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
        public var linkedObjects: Intercom.LinkedObjectList?
        public var aiAgentParticipated: Bool?
        public var aiAgent: Intercom.AiAgent?
        public var salesAgentParticipated: Bool?
        public var salesAgent: Intercom.SalesAgent?
        public var channel: Intercom.ConversationListItem.Channel?
        public var topics: Intercom.ConversationListItem.Topics?
        public var ticket: Intercom.ConversationListItem.Ticket?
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
            state: Intercom.ConversationListItem.State? = nil,
            read: Bool? = nil,
            priority: Intercom.ConversationListItem.Priority? = nil,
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
            linkedObjects: Intercom.LinkedObjectList? = nil,
            aiAgentParticipated: Bool? = nil,
            aiAgent: Intercom.AiAgent? = nil,
            salesAgentParticipated: Bool? = nil,
            salesAgent: Intercom.SalesAgent? = nil,
            channel: Intercom.ConversationListItem.Channel? = nil,
            topics: Intercom.ConversationListItem.Topics? = nil,
            ticket: Intercom.ConversationListItem.Ticket? = nil,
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
            self.linkedObjects = linkedObjects
            self.aiAgentParticipated = aiAgentParticipated
            self.aiAgent = aiAgent
            self.salesAgentParticipated = salesAgentParticipated
            self.salesAgent = salesAgent
            self.channel = channel
            self.topics = topics
            self.ticket = ticket
            self.externalReferences = externalReferences
            self.monitorEvaluations = monitorEvaluations
            self.scorecards = scorecards
        }
    }
}

extension Intercom.ConversationListItem.State {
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

extension Intercom.ConversationListItem.Priority {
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

extension Intercom.ConversationListItem.Topics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicsValue: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: Int64?
        public var name: String?

        public init(type: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension Intercom.ConversationListItem.Ticket.CustomAttributes.Value {
    public static var coder: Intercom.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                if json.isObject { return .fileAttribute(try Intercom.FileAttribute.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .fileAttribute(let value): try Intercom.FileAttribute.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Intercom.ConversationListItem.Ticket.CustomAttributes {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([Int64])
        indirect case fileAttribute(Intercom.FileAttribute)
        case other(JSON)
    }
}

extension Intercom.ConversationListItem.Ticket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var value: Intercom.ConversationListItem.Ticket.CustomAttributes.Value?
        public var type: String?

        public init(value: Intercom.ConversationListItem.Ticket.CustomAttributes.Value? = nil, type: String? = nil) {
            self.value = value
            self.type = type
        }
    }
}

extension Intercom.ConversationListItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case snoozed
        case other(String)
    }
}

extension Intercom.ConversationListItem {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}

extension Intercom.ConversationListItem {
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

extension Intercom.ConversationListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topics: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var topics: [Intercom.ConversationListItem.Topics.TopicsValue]?
        public var totalCount: Int64?

        public init(type: String? = nil, topics: [Intercom.ConversationListItem.Topics.TopicsValue]? = nil, totalCount: Int64? = nil) {
            self.type = type
            self.topics = topics
            self.totalCount = totalCount
        }
    }
}

extension Intercom.ConversationListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ticket: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: Int64?
        public var url: String?
        public var customAttributes: [String: Intercom.ConversationListItem.Ticket.CustomAttributes]?
        public var state: String?
        public var ticketType: String?
        public var ticketTypeDescription: String?
        public var ticketTypeEmoji: String?
        public var ticketCustomStateAdminLabel: String?
        public var ticketCustomStateUserLabel: String?

        public init(
            type: String? = nil,
            id: Int64? = nil,
            url: String? = nil,
            customAttributes: [String: Intercom.ConversationListItem.Ticket.CustomAttributes]? = nil,
            state: String? = nil,
            ticketType: String? = nil,
            ticketTypeDescription: String? = nil,
            ticketTypeEmoji: String? = nil,
            ticketCustomStateAdminLabel: String? = nil,
            ticketCustomStateUserLabel: String? = nil
        ) {
            self.type = type
            self.id = id
            self.url = url
            self.customAttributes = customAttributes
            self.state = state
            self.ticketType = ticketType
            self.ticketTypeDescription = ticketTypeDescription
            self.ticketTypeEmoji = ticketTypeEmoji
            self.ticketCustomStateAdminLabel = ticketCustomStateAdminLabel
            self.ticketCustomStateUserLabel = ticketCustomStateUserLabel
        }
    }
}
