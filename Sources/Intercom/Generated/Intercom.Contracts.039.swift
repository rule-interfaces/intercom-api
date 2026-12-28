public import Intercom_Types

extension Intercom.Path.Download {
    public struct Content: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Download {
    public var content: Intercom.Path.Download.Content { .init(contract: contract) }
}
