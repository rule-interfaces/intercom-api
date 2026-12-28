public import Intercom_Types

extension Intercom.Path.Export {
    public struct Content: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export {
    public var content: Intercom.Path.Export.Content { .init(contract: contract) }
}
