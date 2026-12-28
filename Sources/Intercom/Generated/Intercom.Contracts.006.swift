import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Admins {
    public struct ActivityLogs: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Admins {
    public var activityLogs: Intercom.Path.Admins.ActivityLogs { .init(contract: contract) }
}

extension Intercom.Path.Admins.ActivityLogs {
    public func get(createdAtAfter: String? = nil, createdAtBefore: String? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.ActivityLogList {
        try await self.contract.admins.activityLogs.get(
            IntercomContracts1.Admins.ActivityLogs.Request.GetQuery(createdAtAfter: createdAtAfter, createdAtBefore: createdAtBefore, page: page, perPage: perPage)
        )
    }
}
