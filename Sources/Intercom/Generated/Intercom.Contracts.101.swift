public import Intercom_Types

extension Intercom.Path {
    public struct Ecommerce: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var ecommerce: Intercom.Path.Ecommerce { .init(contract: contract) }
}
