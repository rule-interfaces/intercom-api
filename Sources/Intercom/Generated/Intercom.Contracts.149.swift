import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Admin: Sendable {
        package let contract: IntercomContracts.API
        package let adminId: Int64
    }
}

extension Intercom.Path {
    public func admin(_ adminId: Int64) -> Intercom.Path.Admin { .init(contract: contract, adminId: adminId) }
}

extension Intercom.Path.Admin {
    public func get() async throws(Intercom.Failure) -> Intercom.Admin? { try await self.contract.admins.get(adminId: self.adminId) }
}
