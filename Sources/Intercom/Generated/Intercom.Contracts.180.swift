import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Banners: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var banners: Intercom.Path.Contact.Banners { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Banners {
    public func get() async throws(Intercom.Failure) -> Intercom.BannerList { try await self.contract.contacts.banners.get(contactId: self.contactId) }
}
