public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct MergeHistories: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var mergeHistories: Intercom.Path.Contact.MergeHistories { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.MergeHistories {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: IntercomContracts1.Contacts.MergeHistories.Request.ListQuery.Order? = nil
    ) async throws(Intercom.Failure) -> Intercom.MergeHistoryList {
        try await self.contract.contacts.mergeHistories.list(contactId: self.contactId, IntercomContracts1.Contacts.MergeHistories.Request.ListQuery(cursor: cursor, perPage: perPage, order: order))
    }
}
