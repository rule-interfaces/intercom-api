public import Intercom_Types

extension Intercom.Path {
    public struct Export: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var export: Intercom.Path.Export { .init(contract: contract) }
}
