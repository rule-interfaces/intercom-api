public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Ask: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var ask: Intercom.Path.Fin.Ask { .init(contract: contract) }
}

extension Intercom.Path.Fin.Ask {
    public func create(
        conversationId: String,
        message: Intercom.FinAgentMessage,
        user: Intercom.FinAgentUser,
        conversationMetadata: Intercom.FinAgentConversationMetadata? = nil,
        attachments: [Intercom.FinAgentAttachment]? = nil,
        environment: String? = nil,
        responseFormat: IntercomContracts1.Fin.Ask.Request.Create.ResponseFormat? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Ask.Reply.Create {
        try await self.contract.fin.ask.create(
            IntercomContracts1.Fin.Ask.Request.Create(
                conversationId: conversationId,
                message: message,
                user: user,
                conversationMetadata: conversationMetadata,
                attachments: attachments,
                environment: environment,
                responseFormat: responseFormat
            )
        )
    }
}
