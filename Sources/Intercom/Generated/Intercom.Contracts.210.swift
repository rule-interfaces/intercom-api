import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct SlaRule: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func slaRule(_ id: String) -> Intercom.Path.SlaRule { .init(contract: contract, id: id) }
}

extension Intercom.Path.SlaRule {
    public func get() async throws(Intercom.Failure) -> Intercom.SlaRule { try await self.contract.slaRules.get(id: self.id) }
}
