public import Intercom_Types

extension Intercom.Path.FinVoice {
    public struct Conversation: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.FinVoice {
    public var conversation: Intercom.Path.FinVoice.Conversation { .init(contract: contract) }
}
