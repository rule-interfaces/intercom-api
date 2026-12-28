import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contact {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
        package let tagId: String
    }
}

extension Intercom.Path.Contact {
    public func tag(_ tagId: String) -> Intercom.Path.Contact.Tag { .init(contract: contract, contactId: contactId, tagId: tagId) }
}

extension Intercom.Path.Contact.Tag {
    public func delete() async throws(Intercom.Failure) -> Intercom.Tag { try await self.contract.contacts.tags.delete(contactId: self.contactId, tagId: self.tagId) }
}
