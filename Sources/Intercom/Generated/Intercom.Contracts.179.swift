import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contact {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var tags: Intercom.Path.Contact.Tags { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Tags {
    public func get() async throws(Intercom.Failure) -> Intercom.TagList { try await self.contract.contacts.tags.get(contactId: self.contactId) }

    public func create(id: String) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.contacts.tags.create(contactId: self.contactId, IntercomContracts1.Contacts.Tags.Request.Create(id: id))
    }
}
