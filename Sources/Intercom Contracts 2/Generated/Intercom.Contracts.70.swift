public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON

extension IntercomContracts2.FinVoice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversation: Conversation.Interface, Sendable {
        public protocol Interface {
            func list(conversationId: String) async throws(Intercom.Failure) -> [Intercom.AiCallResponse]
        }
    }
}

extension IntercomContracts2.FinVoice.Conversation: HTTP.Interface {}

extension IntercomContracts2.FinVoice.Conversation.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fin_voice/conversation"
        \.conversationId
    }
}
