public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contacts {
    public struct Bulk: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var bulk: Intercom.Path.Contacts.Bulk { .init(contract: contract) }
}

extension Intercom.Path.Contacts.Bulk {
    public func create(
        contacts: [IntercomContracts1.Contacts.Bulk.Request.Create.Contacts],
        job: IntercomContracts1.Contacts.Bulk.Request.Create.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob {
        try await self.contract.contacts.bulk.create(IntercomContracts1.Contacts.Bulk.Request.Create(contacts: contacts, job: job))
    }

    public func update(
        contacts: [IntercomContracts1.Contacts.Bulk.Request.Update.Contacts],
        job: IntercomContracts1.Contacts.Bulk.Request.Update.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContactsBulkJob {
        try await self.contract.contacts.bulk.update(IntercomContracts1.Contacts.Bulk.Request.Update(contacts: contacts, job: job))
    }
}
