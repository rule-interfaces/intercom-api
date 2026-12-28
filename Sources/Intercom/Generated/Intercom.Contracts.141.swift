import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.FinVoice.Collect {
    public struct Item: Sendable {
        package let contract: IntercomContracts.API
        package let id: Int64
    }
}

extension Intercom.Path.FinVoice.Collect {
    public func callAsFunction(_ id: Int64) -> Intercom.Path.FinVoice.Collect.Item { .init(contract: contract, id: id) }
}

extension Intercom.Path.FinVoice.Collect.Item {
    public func get() async throws(Intercom.Failure) -> Intercom.AiCallResponse { try await self.contract.finVoice.collect.get(id: self.id) }
}
