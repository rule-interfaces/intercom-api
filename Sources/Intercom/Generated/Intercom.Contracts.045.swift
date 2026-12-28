public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Reply: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var reply: Intercom.Path.Fin.Reply { .init(contract: contract) }
}

extension Intercom.Path.Fin.Reply {
    public func create(
        conversationId: String,
        message: Intercom.FinAgentMessage,
        user: Intercom.FinAgentUser,
        attachments: [Intercom.FinAgentAttachment]? = nil,
        responseFormat: IntercomContracts1.Fin.Reply.Request.Create.ResponseFormat? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Reply.Reply.Create {
        try await self.contract.fin.reply.create(
            IntercomContracts1.Fin.Reply.Request.Create(conversationId: conversationId, message: message, user: user, attachments: attachments, responseFormat: responseFormat)
        )
    }
}
