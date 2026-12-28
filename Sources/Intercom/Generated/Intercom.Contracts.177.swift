import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Segments: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var segments: Intercom.Path.Contact.Segments { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Segments {
    public func get() async throws(Intercom.Failure) -> Intercom.ContactSegments { try await self.contract.contacts.segments.get(contactId: self.contactId) }
}
