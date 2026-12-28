import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Admins {
    public struct FindByEmail: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Admins {
    public var findByEmail: Intercom.Path.Admins.FindByEmail { .init(contract: contract) }
}

extension Intercom.Path.Admins.FindByEmail {
    public func get(email: String) async throws(Intercom.Failure) -> Intercom.Admin? {
        try await self.contract.admins.findByEmail.get(IntercomContracts1.Admins.FindByEmail.Request.GetQuery(email: email))
    }
}
