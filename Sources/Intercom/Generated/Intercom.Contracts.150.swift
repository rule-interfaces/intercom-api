import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Admin {
    public struct Away: Sendable {
        package let contract: IntercomContracts.API
        package let adminId: Int64
    }
}

extension Intercom.Path.Admin {
    public var away: Intercom.Path.Admin.Away { .init(contract: contract, adminId: adminId) }
}

extension Intercom.Path.Admin.Away {
    public func update(awayModeEnabled: Bool, awayModeReassign: Bool, awayStatusReasonId: Int64? = nil) async throws(Intercom.Failure) -> Intercom.Admin? {
        try await self.contract.admins.away.update(
            adminId: self.adminId,
            IntercomContracts1.Admins.Away.Request.Update(awayModeEnabled: awayModeEnabled, awayModeReassign: awayModeReassign, awayStatusReasonId: awayStatusReasonId)
        )
    }
}
