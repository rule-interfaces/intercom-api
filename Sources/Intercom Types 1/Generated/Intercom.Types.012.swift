public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Intercom {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinAgentMessage: Hashable, Sendable, JSON.Coded {
        public var author: Intercom.FinAgentMessage.Author
        public var body: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timestampMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            author: Intercom.FinAgentMessage.Author,
            body: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timestampMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.author = author
            self.body = body
            self.timestamp = timestamp
            self.timestampMs = timestampMs
        }
    }
}

extension Intercom.FinAgentMessage.Author {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "agent": .agent
            case "fin": .fin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .agent: "agent"
        case .fin: "fin"
        case .other(let value): value
        }
    }
}

extension Intercom.FinAgentMessage {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case agent
        case fin
        case other(String)
    }
}
