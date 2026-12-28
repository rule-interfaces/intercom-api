public import Intercom_Types

extension Intercom.Path {
    public struct Fin: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var fin: Intercom.Path.Fin { .init(contract: contract) }
}
