public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.FinVoice {
    public struct Register: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.FinVoice {
    public var register: Intercom.Path.FinVoice.Register { .init(contract: contract) }
}

extension Intercom.Path.FinVoice.Register {
    public func create(
        phoneNumber: String,
        callId: String,
        source: IntercomContracts2.FinVoice.Register.Request.Create.Source? = nil,
        vendorInternalId: String? = nil,
        data: IntercomContracts2.FinVoice.Register.Request.Create.Data? = nil
    ) async throws(Intercom.Failure) -> Intercom.AiCallResponse {
        try await self.contract.finVoice.register.create(
            IntercomContracts2.FinVoice.Register.Request.Create(phoneNumber: phoneNumber, callId: callId, source: source, vendorInternalId: vendorInternalId, data: data)
        )
    }
}
