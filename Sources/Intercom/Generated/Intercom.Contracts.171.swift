public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Contact: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path {
    public func contact(_ contactId: String) -> Intercom.Path.Contact { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact {
    public func get(includeMergeHistory: Bool? = nil, escapeIdentity: Bool? = nil) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Reply.Get {
        try await self.contract.contacts.get(contactId: self.contactId, IntercomContracts1.Contacts.Request.GetQuery(includeMergeHistory: includeMergeHistory, escapeIdentity: escapeIdentity))
    }

    public func update(_ query: IntercomContracts1.Contacts.Request.UpdateQuery, _ request: Intercom.UpdateContactRequest) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.Reply.Update {
        try await self.contract.contacts.update(contactId: self.contactId, query, request)
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.ContactDeleted { try await self.contract.contacts.delete(contactId: self.contactId) }

    public func archive() async throws(Intercom.Failure) -> Intercom.ContactArchived { try await self.contract.contacts.archive(contactId: self.contactId) }

    public func unarchive() async throws(Intercom.Failure) -> Intercom.ContactUnarchived { try await self.contract.contacts.unarchive(contactId: self.contactId) }

    public func block() async throws(Intercom.Failure) -> Intercom.ContactBlocked { try await self.contract.contacts.block(contactId: self.contactId) }
}
