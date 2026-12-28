public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Fin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Escalate: Escalate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: IntercomContracts1.Fin.Escalate.Request.Create) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Escalate.Reply.Create
        }
    }
}

extension IntercomContracts1.Fin.Escalate: HTTP.Interface {}

extension IntercomContracts1.Fin.Escalate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fin/escalate"
        HTTP.Body.json(IntercomContracts1.Fin.Escalate.Request.Create.self)
    }
}

extension IntercomContracts1.Fin.Escalate {
    public enum Request {}
}

extension IntercomContracts1.Fin.Escalate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var user: Intercom.FinAgentUser?
        public var context: String?

        public init(conversationId: String? = nil, user: Intercom.FinAgentUser? = nil, context: String? = nil) {
            self.conversationId = conversationId
            self.user = user
            self.context = context
        }
    }
}

extension IntercomContracts1.Fin.Escalate {
    public enum Reply {}
}

extension IntercomContracts1.Fin.Escalate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var intercomConversationId: String?
        public var status: String?

        public init(conversationId: String? = nil, intercomConversationId: String? = nil, status: String? = nil) {
            self.conversationId = conversationId
            self.intercomConversationId = intercomConversationId
            self.status = status
        }
    }
}
