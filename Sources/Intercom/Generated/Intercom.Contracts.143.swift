public import Intercom_Types

extension Intercom.Path.FinVoice {
    public struct PhoneNumber: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.FinVoice {
    public var phoneNumber: Intercom.Path.FinVoice.PhoneNumber { .init(contract: contract) }
}
