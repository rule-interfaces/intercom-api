public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contacts {
    public struct Merge: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var merge: Intercom.Path.Contacts.Merge { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Merge {
    public func create(
        _ query: IntercomContracts1.Contacts.Merge.Request.CreateQuery,
        _ request: IntercomContracts1.Contacts.Merge.Request.Create
    ) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Merge.Reply.Create {
        try await self.contract.contacts.merge.create(query, request)
    }
}
