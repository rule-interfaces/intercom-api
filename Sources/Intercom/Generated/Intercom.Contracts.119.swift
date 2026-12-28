import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Roles: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var roles: Intercom.Path.Roles { .init(contract: contract) }
}

extension Intercom.Path.Roles {
    public func get() async throws(Intercom.Failure) -> Intercom.RoleList { try await self.contract.roles.get() }
}
