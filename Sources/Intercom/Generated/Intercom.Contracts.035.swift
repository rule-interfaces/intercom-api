public import Intercom_Types

extension Intercom.Path.Export {
    public struct Workflows: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export {
    public var workflows: Intercom.Path.Export.Workflows { .init(contract: contract) }
}
