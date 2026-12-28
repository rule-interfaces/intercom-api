import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Messages.Whatsapp {
    public struct Status: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Messages.Whatsapp {
    public var status: Intercom.Path.Messages.Whatsapp.Status { .init(contract: contract) }
}

extension Intercom.Path.Messages.Whatsapp.Status {
    public func get(messageId: String) async throws(Intercom.Failure) -> Intercom.WhatsappMessageStatus {
        try await self.contract.messages.whatsapp.status.get(IntercomContracts2.Messages.Whatsapp.Status.Request.GetQuery(messageId: messageId))
    }
}
