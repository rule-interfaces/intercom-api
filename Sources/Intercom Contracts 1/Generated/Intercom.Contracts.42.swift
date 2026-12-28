public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension IntercomContracts1.Fin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Procedures: Procedures.Interface, Sendable {
        public protocol Interface {
            func run(procedureId: String, _ request: IntercomContracts1.Fin.Procedures.Request.Run) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Procedures.Reply.Run
        }
    }
}

extension IntercomContracts1.Fin.Procedures: HTTP.Interface {}

extension IntercomContracts1.Fin.Procedures.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin/procedures"
        \.procedureId
        "run"
        HTTP.Body.json(IntercomContracts1.Fin.Procedures.Request.Run.self)
    }
}

extension IntercomContracts1.Fin.Procedures {
    public enum Request {}
}

extension IntercomContracts1.Fin.Procedures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var user: Intercom.FinAgentUser
        public var message: IntercomContracts1.Fin.Procedures.Request.Run.Message?
        public var conversationMetadata: IntercomContracts1.Fin.Procedures.Request.Run.ConversationMetadata?
        public var environment: String?

        public init(
            conversationId: String,
            user: Intercom.FinAgentUser,
            message: IntercomContracts1.Fin.Procedures.Request.Run.Message? = nil,
            conversationMetadata: IntercomContracts1.Fin.Procedures.Request.Run.ConversationMetadata? = nil,
            environment: String? = nil
        ) {
            self.conversationId = conversationId
            self.user = user
            self.message = message
            self.conversationMetadata = conversationMetadata
            self.environment = environment
        }
    }
}

extension IntercomContracts1.Fin.Procedures {
    public enum Reply {}
}

extension IntercomContracts1.Fin.Procedures.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var intercomConversationId: String?
        public var userId: String?
        public var procedureId: String?
        public var status: IntercomContracts1.Fin.Procedures.Reply.Run.Status?
        public var createdAtMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errors: Intercom.FinAgentAttributeErrors?

        public init(
            conversationId: String? = nil,
            intercomConversationId: String? = nil,
            userId: String? = nil,
            procedureId: String? = nil,
            status: IntercomContracts1.Fin.Procedures.Reply.Run.Status? = nil,
            createdAtMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errors: Intercom.FinAgentAttributeErrors? = nil
        ) {
            self.conversationId = conversationId
            self.intercomConversationId = intercomConversationId
            self.userId = userId
            self.procedureId = procedureId
            self.status = status
            self.createdAtMs = createdAtMs
            self.errors = errors
        }
    }
}

extension IntercomContracts1.Fin.Procedures.Request.Run.Message.Author {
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

extension IntercomContracts1.Fin.Procedures.Request.Run.Message {
    public enum Author: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case agent
        case fin
        case other(String)
    }
}

extension IntercomContracts1.Fin.Procedures.Request.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var author: IntercomContracts1.Fin.Procedures.Request.Run.Message.Author?

        public init(body: String, author: IntercomContracts1.Fin.Procedures.Request.Run.Message.Author? = nil) {
            self.body = body
            self.author = author
        }
    }
}

extension IntercomContracts1.Fin.Procedures.Request.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationMetadata: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?

        public init(attributes: JSON? = nil) {
            self.attributes = attributes
        }
    }
}

extension IntercomContracts1.Fin.Procedures.Reply.Run.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thinking": .thinking
            case "replying": .replying
            case "awaiting_user_reply": .awaitingUserReply
            case "escalated": .escalated
            case "resolved": .resolved
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thinking: "thinking"
        case .replying: "replying"
        case .awaitingUserReply: "awaiting_user_reply"
        case .escalated: "escalated"
        case .resolved: "resolved"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Fin.Procedures.Reply.Run {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thinking
        case replying
        case awaitingUserReply
        case escalated
        case resolved
        case complete
        case other(String)
    }
}
