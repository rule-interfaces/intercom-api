public import Intercom_Types

extension Intercom.Path {
    public struct Ai: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var ai: Intercom.Path.Ai { .init(contract: contract) }
}
