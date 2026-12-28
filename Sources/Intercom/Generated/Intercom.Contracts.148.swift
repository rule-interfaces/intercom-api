import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Macro: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func macro(_ id: String) -> Intercom.Path.Macro { .init(contract: contract, id: id) }
}

extension Intercom.Path.Macro {
    public func get() async throws(Intercom.Failure) -> Intercom.Macro? { try await self.contract.macros.get(id: self.id) }
}
