public import Intercom_Types

extension Intercom.Path.FinVoice {
    public struct Collect: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.FinVoice {
    public var collect: Intercom.Path.FinVoice.Collect { .init(contract: contract) }
}
