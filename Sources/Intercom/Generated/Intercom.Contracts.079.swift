public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contacts.Bulk {
    public struct Delete: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts.Bulk {
    public var delete: Intercom.Path.Contacts.Bulk.Delete { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Bulk.Delete {
    public func create(
        contacts: [IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Contacts],
        job: IntercomContracts1.Contacts.Bulk.Delete.Request.Create.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob {
        try await self.contract.contacts.bulk.delete.create(IntercomContracts1.Contacts.Bulk.Delete.Request.Create(contacts: contacts, job: job))
    }
}
