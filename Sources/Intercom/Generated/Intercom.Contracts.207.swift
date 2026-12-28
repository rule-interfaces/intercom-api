import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Role: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func role(_ id: String) -> Intercom.Path.Role { .init(contract: contract, id: id) }
}

extension Intercom.Path.Role {
    public func get() async throws(Intercom.Failure) -> Intercom.Role { try await self.contract.roles.get(id: self.id) }
}
