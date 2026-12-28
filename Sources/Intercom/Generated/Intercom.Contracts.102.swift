public import Intercom_Types

extension Intercom.Path.Ecommerce {
    public struct Connectors: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Ecommerce {
    public var connectors: Intercom.Path.Ecommerce.Connectors { .init(contract: contract) }
}
