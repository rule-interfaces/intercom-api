public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts2.Tickets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkedConversations: LinkedConversations.Interface, Sendable {
        public protocol Interface {
            func create(ticketId: String, _ request: IntercomContracts2.Tickets.LinkedConversations.Request.Create) async throws(Intercom.Failure) -> Intercom.Conversation
            func delete(ticketId: String, id: String) async throws(Intercom.Failure) -> Intercom.Conversation
        }
    }
}

extension IntercomContracts2.Tickets.LinkedConversations: HTTP.Interface {}

extension IntercomContracts2.Tickets.LinkedConversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tickets"
        \.ticketId
        "linked_conversations"
        HTTP.Body.json(IntercomContracts2.Tickets.LinkedConversations.Request.Create.self)
    }
}

extension IntercomContracts2.Tickets.LinkedConversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tickets"
        \.ticketId
        "linked_conversations"
        \.id
    }
}

extension IntercomContracts2.Tickets.LinkedConversations {
    public enum Request {}
}

extension IntercomContracts2.Tickets.LinkedConversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String

        public init(conversationId: String) {
            self.conversationId = conversationId
        }
    }
}
