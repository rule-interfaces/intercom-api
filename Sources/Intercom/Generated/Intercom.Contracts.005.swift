import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Admins: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var admins: Intercom.Path.Admins { .init(contract: contract) }
}

extension Intercom.Path.Admins {
    public func get(displayAvatar: Bool? = nil) async throws(Intercom.Failure) -> Intercom.AdminList {
        try await self.contract.admins.get(IntercomContracts1.Admins.Request.GetQuery(displayAvatar: displayAvatar))
    }
}
