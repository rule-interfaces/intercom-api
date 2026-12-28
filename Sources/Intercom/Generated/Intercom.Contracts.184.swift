import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contact {
    public struct Banner: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
        package let viewId: String
    }
}

extension Intercom.Path.Contact {
    public func banner(_ viewId: String) -> Intercom.Path.Contact.Banner { .init(contract: contract, contactId: contactId, viewId: viewId) }
}

extension Intercom.Path.Contact.Banner {
    public func dismiss() async throws(Intercom.Failure) -> Intercom.BannerDismiss { try await self.contract.contacts.banners.dismiss(contactId: self.contactId, viewId: self.viewId) }
}
