public import Intercom_Contracts_1
public import Intercom_Types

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
        _ query: IntercomContracts1.Contacts.Search.Request.CreateQuery,
        _ request: IntercomContracts1.Contacts.Search.Request.Create
    ) async throws(Intercom.Failure) -> Intercom.ContactList {
        try await self.contract.contacts.search.create(query, request)
    }
}
