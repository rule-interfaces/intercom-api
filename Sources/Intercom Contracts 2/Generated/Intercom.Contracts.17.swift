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
    public struct TeamHandlingSegments: TeamHandlingSegments.Interface, Sendable {
        public protocol Interface {
            func get(conversationId: String) async throws(Intercom.Failure) -> Intercom.TeamHandlingSegmentList
        }
    }
}

extension IntercomContracts2.Conversations.TeamHandlingSegments: HTTP.Interface {}

extension IntercomContracts2.Conversations.TeamHandlingSegments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("conversations/attributes/{}")
        "conversations"
        \.conversationId
        "team_handling_segments"
    }
}
