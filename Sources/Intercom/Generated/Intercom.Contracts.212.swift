import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Call: Sendable {
        package let contract: IntercomContracts.API
        package let callId: String
    }
}

extension Intercom.Path {
    public func call(_ callId: String) -> Intercom.Path.Call { .init(contract: contract, callId: callId) }
}

extension Intercom.Path.Call {
    public func get() async throws(Intercom.Failure) -> Intercom.Call { try await self.contract.calls.get(callId: self.callId) }
}
