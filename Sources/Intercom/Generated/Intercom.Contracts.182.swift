import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Subscription: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
        package let subscriptionId: String
    }
}

extension Intercom.Path.Contact {
    public func subscription(_ subscriptionId: String) -> Intercom.Path.Contact.Subscription { .init(contract: contract, contactId: contactId, subscriptionId: subscriptionId) }
}

extension Intercom.Path.Contact.Subscription {
    public func delete() async throws(Intercom.Failure) -> Intercom.SubscriptionType {
        try await self.contract.contacts.subscriptions.delete(contactId: self.contactId, subscriptionId: self.subscriptionId)
    }
}
