import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contacts {
    public struct Deleted: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var deleted: Intercom.Path.Contacts.Deleted { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Deleted {
    public func list(perPage: Int64? = nil, page: Int64? = nil, escapeIdentity: Bool? = nil) async throws(Intercom.Failure) -> Intercom.DeletedContactList {
        try await self.contract.contacts.deleted.list(IntercomContracts1.Contacts.Deleted.Request.ListQuery(perPage: perPage, page: page, escapeIdentity: escapeIdentity))
    }
}
