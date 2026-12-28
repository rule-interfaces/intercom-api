public import HTTP
public import HTTP_Router_Reply
public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Call {
    public struct Recording: Sendable {
        package let contract: IntercomContracts.API
        package let callId: String
    }
}

extension Intercom.Path.Call {
    public var recording: Intercom.Path.Call.Recording { .init(contract: contract, callId: callId) }
}

extension Intercom.Path.Call.Recording {
    public func get() async throws(Intercom.Failure) { _ = try await self.contract.calls.recording.get(callId: self.callId) }

    public func delete(includeTranscripts: Bool? = nil) async throws(Intercom.Failure) -> Intercom.DeletedCallRecordingObject {
        try await self.contract.calls.recording.delete(callId: self.callId, IntercomContracts2.Calls.Recording.Request.DeleteQuery(includeTranscripts: includeTranscripts))
    }

    public func getReply() async throws(Intercom.Failure) -> HTTP.Reply.Message<IntercomContracts2.Calls.Recording.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.calls.recording.get(callId: self.callId)
    }
}
