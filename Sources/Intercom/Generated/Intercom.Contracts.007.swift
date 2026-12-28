import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Admins.ActivityLogs {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Admins.ActivityLogs {
    public var search: Intercom.Path.Admins.ActivityLogs.Search { .init(contract: contract) }
}

extension Intercom.Path.Admins.ActivityLogs.Search {
    public func create(
        createdAtAfter: Int64? = nil,
        createdAtBefore: Int64? = nil,
        eventTypes: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.ActivityLogList {
        try await self.contract.admins.activityLogs.search.create(
            IntercomContracts1.Admins.ActivityLogs.Search.Request.Create(createdAtAfter: createdAtAfter, createdAtBefore: createdAtBefore, eventTypes: eventTypes, page: page, perPage: perPage)
        )
    }
}
