public import Intercom_Types

extension Intercom.Path.FinVoice {
    public struct ExternalId: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.FinVoice {
    public var externalId: Intercom.Path.FinVoice.ExternalId { .init(contract: contract) }
}
