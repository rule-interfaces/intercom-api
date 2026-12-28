import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Subscriptions: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var subscriptions: Intercom.Path.Contact.Subscriptions { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Subscriptions {
    public func get() async throws(Intercom.Failure) -> Intercom.SubscriptionTypeList { try await self.contract.contacts.subscriptions.get(contactId: self.contactId) }

    public func create(id: String, consentType: String? = nil) async throws(Intercom.Failure) -> Intercom.SubscriptionType {
        try await self.contract.contacts.subscriptions.create(contactId: self.contactId, IntercomContracts1.Contacts.Subscriptions.Request.Create(id: id, consentType: consentType))
    }
}
