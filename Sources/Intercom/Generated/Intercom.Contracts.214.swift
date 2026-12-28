import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Call {
    public struct Transcript: Sendable {
        package let contract: IntercomContracts.API
        package let callId: String
    }
}

extension Intercom.Path.Call {
    public var transcript: Intercom.Path.Call.Transcript { .init(contract: contract, callId: callId) }
}

extension Intercom.Path.Call.Transcript {
    public func list() async throws(Intercom.Failure) -> [Intercom.CallTranscriptTurn] { try await self.contract.calls.transcript.list(callId: self.callId) }
}
