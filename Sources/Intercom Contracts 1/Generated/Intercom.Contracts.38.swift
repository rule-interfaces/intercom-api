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
    public struct Reply: Reply.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Fin.Reply.Request.Create) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Reply.Reply.Create
        }
    }
}

extension IntercomContracts1.Fin.Reply: HTTP.Interface {}

extension IntercomContracts1.Fin.Reply.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin/reply"
        HTTP.Body.json(IntercomContracts1.Fin.Reply.Request.Create.self)
    }
}

extension IntercomContracts1.Fin.Reply {
    public enum Request {}
}

extension IntercomContracts1.Fin.Reply.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var message: Intercom.FinAgentMessage
        public var user: Intercom.FinAgentUser
        public var attachments: [Intercom.FinAgentAttachment]?
        public var responseFormat: IntercomContracts1.Fin.Reply.Request.Create.ResponseFormat?

        public init(
            conversationId: String,
            message: Intercom.FinAgentMessage,
            user: Intercom.FinAgentUser,
            attachments: [Intercom.FinAgentAttachment]? = nil,
            responseFormat: IntercomContracts1.Fin.Reply.Request.Create.ResponseFormat? = nil
        ) {
            self.conversationId = conversationId
            self.message = message
            self.user = user
            self.attachments = attachments
            self.responseFormat = responseFormat
        }
    }
}

extension IntercomContracts1.Fin.Reply {
    public enum Reply {}
}

extension IntercomContracts1.Fin.Reply.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var intercomConversationId: String?
        public var userId: String?
        public var status: IntercomContracts1.Fin.Reply.Reply.Create.Status?
        public var createdAtMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errors: Intercom.FinAgentAttributeErrors?

        public init(
            conversationId: String? = nil,
            intercomConversationId: String? = nil,
            userId: String? = nil,
            status: IntercomContracts1.Fin.Reply.Reply.Create.Status? = nil,
            createdAtMs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errors: Intercom.FinAgentAttributeErrors? = nil
        ) {
            self.conversationId = conversationId
            self.intercomConversationId = intercomConversationId
            self.userId = userId
            self.status = status
            self.createdAtMs = createdAtMs
            self.errors = errors
        }
    }
}

extension IntercomContracts1.Fin.Reply.Request.Create.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension IntercomContracts1.Fin.Reply.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case other(String)
    }
}

extension IntercomContracts1.Fin.Reply.Reply.Create.Status {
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

extension IntercomContracts1.Fin.Reply.Reply.Create {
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
