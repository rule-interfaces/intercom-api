public import Intercom_Types

extension Intercom.Path.Export {
    public struct Cancel: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export {
    public var cancel: Intercom.Path.Export.Cancel { .init(contract: contract) }
}
