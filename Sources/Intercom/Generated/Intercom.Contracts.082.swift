public import Intercom_Types

extension Intercom.Path {
    public struct Content: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var content: Intercom.Path.Content { .init(contract: contract) }
}
