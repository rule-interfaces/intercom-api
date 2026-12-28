import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Me: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var me: Intercom.Path.Me { .init(contract: contract) }
}

extension Intercom.Path.Me {
    public func get() async throws(Intercom.Failure) -> Intercom.AdminWithApp? { try await self.contract.me.get() }
}
