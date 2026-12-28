public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Macro: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?
        public var name: String?
        public var body: String?
        public var bodyText: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibleTo: Intercom.Macro.VisibleTo?
        public var visibleToTeamIds: [String]?
        public var availableOn: [Intercom.Macro.AvailableOn]?

        public init(
            type: String? = nil,
            id: String? = nil,
            name: String? = nil,
            body: String? = nil,
            bodyText: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibleTo: Intercom.Macro.VisibleTo? = nil,
            visibleToTeamIds: [String]? = nil,
            availableOn: [Intercom.Macro.AvailableOn]? = nil
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.body = body
            self.bodyText = bodyText
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.visibleTo = visibleTo
            self.visibleToTeamIds = visibleToTeamIds
            self.availableOn = availableOn
        }
    }
}

extension Intercom.Macro.VisibleTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "everyone": .everyone
            case "specific_teams": .specificTeams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .everyone: "everyone"
        case .specificTeams: "specific_teams"
        case .other(let value): value
        }
    }
}

extension Intercom.Macro.AvailableOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbox": .inbox
            case "messenger": .messenger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbox: "inbox"
        case .messenger: "messenger"
        case .other(let value): value
        }
    }
}

extension Intercom.Macro {
    public enum VisibleTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case everyone
        case specificTeams
        case other(String)
    }
}

extension Intercom.Macro {
    public enum AvailableOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbox
        case messenger
        case other(String)
    }
}
