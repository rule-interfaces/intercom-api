public import Intercom_Types

extension Intercom.Path.Messages {
    public struct Whatsapp: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Messages {
    public var whatsapp: Intercom.Path.Messages.Whatsapp { .init(contract: contract) }
}
