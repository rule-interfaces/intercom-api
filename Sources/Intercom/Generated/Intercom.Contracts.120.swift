public import Intercom_Types

extension Intercom.Path {
    public struct Notes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var notes: Intercom.Path.Notes { .init(contract: contract) }
}
