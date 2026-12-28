public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HandlingEvents: HandlingEvents.Interface, Sendable {
        public protocol Interface {
            func get(conversationId: String) async throws(Intercom.Failure) -> Intercom.HandlingEventList
        }
    }
}

extension IntercomContracts2.Conversations.HandlingEvents: HTTP.Interface {}

extension IntercomContracts2.Conversations.HandlingEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("conversations/attributes/{}")
        "conversations"
        \.conversationId
        "handling_events"
    }
}
