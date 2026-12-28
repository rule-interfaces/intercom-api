public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
import JSON

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Redact: Redact.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Intercom.RedactConversationRequest) async throws(Intercom.Failure) -> Intercom.Conversation
        }
    }
}

extension IntercomContracts2.Conversations.Redact: HTTP.Interface {}

extension IntercomContracts2.Conversations.Redact.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations/redact"
        HTTP.Body.json(Intercom.RedactConversationRequest.self)
    }
}
