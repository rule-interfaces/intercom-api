public import Intercom_Contracts_1
public import Intercom_Types_1

extension Intercom.Path.Contacts {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var search: Intercom.Path.Contacts.Search { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Search {
    public func create(
        query: IntercomContracts1.Contacts.Search.Request.Create.Query,
        includeMergeHistory: Bool? = nil,
        escapeIdentity: Bool? = nil,
        pagination: Intercom.StartingAfterPaging? = nil,
        sort: IntercomContracts1.Contacts.Search.Request.Create.Sort? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContactList {
        try await self.contract.contacts.search.create(
            IntercomContracts1.Contacts.Search.Request.CreateQuery(includeMergeHistory: includeMergeHistory, escapeIdentity: escapeIdentity),
            IntercomContracts1.Contacts.Search.Request.Create(query: query, pagination: pagination, sort: sort)
        )
    }
}
