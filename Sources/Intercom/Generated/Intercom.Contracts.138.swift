public import Intercom_Types

extension Intercom.Path {
    public struct FinVoice: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var finVoice: Intercom.Path.FinVoice { .init(contract: contract) }
}
