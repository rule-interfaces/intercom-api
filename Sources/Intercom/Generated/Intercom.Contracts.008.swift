import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Admins {
    public struct ActivityLogEventTypes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Admins {
    public var activityLogEventTypes: Intercom.Path.Admins.ActivityLogEventTypes { .init(contract: contract) }
}

extension Intercom.Path.Admins.ActivityLogEventTypes {
    public func get() async throws(Intercom.Failure) -> Intercom.ActivityLogEventTypeList { try await self.contract.admins.activityLogEventTypes.get() }
}
