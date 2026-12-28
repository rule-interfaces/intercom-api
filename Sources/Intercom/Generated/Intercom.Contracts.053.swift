public import Intercom_Types

extension Intercom.Path {
    public struct HelpCenter: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var helpCenter: Intercom.Path.HelpCenter { .init(contract: contract) }
}
