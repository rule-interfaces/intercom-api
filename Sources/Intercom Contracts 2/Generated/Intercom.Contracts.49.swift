public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Intercom_Types_1
public import Interface
public import JSON

extension IntercomContracts2.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcript: Transcript.Interface, Sendable {
        public protocol Interface {
            func list(callId: String) async throws(Intercom.Failure) -> [Intercom.CallTranscriptTurn]
        }
    }
}

extension IntercomContracts2.Calls.Transcript: HTTP.Interface {}

extension IntercomContracts2.Calls.Transcript.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "calls"
        \.callId
        "transcript"
    }
}
