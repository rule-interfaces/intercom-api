import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.FinVoice {
    public struct Phone: Sendable {
        package let contract: IntercomContracts.API
        package let phoneNumber: String
    }
}

extension Intercom.Path.FinVoice {
    public func phone(_ phoneNumber: String) -> Intercom.Path.FinVoice.Phone { .init(contract: contract, phoneNumber: phoneNumber) }
}

extension Intercom.Path.FinVoice.Phone {
    public func get() async throws(Intercom.Failure) -> Intercom.AiCallResponse { try await self.contract.finVoice.phoneNumber.get(phoneNumber: self.phoneNumber) }
}
