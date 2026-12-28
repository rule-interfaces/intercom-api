import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.FinVoice {
    public struct External: Sendable {
        package let contract: IntercomContracts.API
        package let externalId: String
    }
}

extension Intercom.Path.FinVoice {
    public func external(_ externalId: String) -> Intercom.Path.FinVoice.External { .init(contract: contract, externalId: externalId) }
}

extension Intercom.Path.FinVoice.External {
    public func get() async throws(Intercom.Failure) -> Intercom.AiCallResponse { try await self.contract.finVoice.externalId.get(externalId: self.externalId) }
}
