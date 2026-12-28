import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct IpAllowlist: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var ipAllowlist: Intercom.Path.IpAllowlist { .init(contract: contract) }
}

extension Intercom.Path.IpAllowlist {
    public func get() async throws(Intercom.Failure) -> Intercom.IpAllowlist { try await self.contract.ipAllowlist.get() }

    public func update(type: String? = nil, enabled: Bool? = nil, ipAllowlist: [String]? = nil) async throws(Intercom.Failure) -> Intercom.IpAllowlist {
        try await self.contract.ipAllowlist.update(IntercomContracts1.IpAllowlist.Request.Update(type: type, enabled: enabled, ipAllowlist: ipAllowlist))
    }
}
