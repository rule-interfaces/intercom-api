public import Intercom_Types

extension Intercom.Path.Conversations {
    public struct Stream: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations {
    public var stream: Intercom.Path.Conversations.Stream { .init(contract: contract) }
}
