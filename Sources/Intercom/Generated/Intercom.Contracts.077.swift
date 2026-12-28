public import Intercom_Types

extension Intercom.Path.Contacts {
    public struct FindByExternalId: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Contacts {
    public var findByExternalId: Intercom.Path.Contacts.FindByExternalId { .init(contract: contract) }
}
