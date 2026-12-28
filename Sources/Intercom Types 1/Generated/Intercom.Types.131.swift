public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHandlingSegment: Hashable, Sendable, JSON.Coded {
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var team: Intercom.TeamHandlingSegment.Team?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startReason: String?
        public var endReason: String?

        public init(
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            team: Intercom.TeamHandlingSegment.Team? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startReason: String? = nil,
            endReason: String? = nil
        ) {
            self.startedAt = startedAt
            self.team = team
            self.endedAt = endedAt
            self.startReason = startReason
            self.endReason = endReason
        }
    }
}

extension Intercom.TeamHandlingSegment.Team.TypeValue {
    public var description: String { rawValue }
}

extension Intercom.TeamHandlingSegment.Team {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Intercom.TeamHandlingSegment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public let type: Intercom.TeamHandlingSegment.Team.TypeValue
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
            self.type = .team
        }

        private init(type: Intercom.TeamHandlingSegment.Team.TypeValue, id: String, name: String) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}
