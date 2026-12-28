public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Notes: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var notes: Intercom.Path.Contact.Notes { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Notes {
    public func list(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Contacts.Notes.Request.ListQuery.Order? = nil) async throws(Intercom.Failure) -> Intercom.NoteList {
        try await self.contract.contacts.notes.list(contactId: self.contactId, IntercomContracts1.Contacts.Notes.Request.ListQuery(page: page, perPage: perPage, order: order))
    }

    public func create(body: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Note {
        try await self.contract.contacts.notes.create(contactId: self.contactId, IntercomContracts1.Contacts.Notes.Request.Create(body: body, adminId: adminId))
    }
}
