import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contacts {
    public struct Activities: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var activities: Intercom.Path.Contacts.Activities { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Activities {
    public func get(perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.ContactActivityList {
        try await self.contract.contacts.activities.get(IntercomContracts1.Contacts.Activities.Request.GetQuery(perPage: perPage, startingAfter: startingAfter))
    }
}
