public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Start: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var start: Intercom.Path.Fin.Start { .init(contract: contract) }
}

extension Intercom.Path.Fin.Start {
    public func create(
        conversationId: String,
        message: Intercom.FinAgentMessage,
        user: Intercom.FinAgentUser,
        attachments: [Intercom.FinAgentAttachment]? = nil,
        conversationMetadata: Intercom.FinAgentConversationMetadata? = nil,
        environment: String? = nil,
        responseFormat: IntercomContracts1.Fin.Start.Request.Create.ResponseFormat? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Start.Reply.Create {
        try await self.contract.fin.start.create(
            IntercomContracts1.Fin.Start.Request.Create(
                conversationId: conversationId,
                message: message,
                user: user,
                attachments: attachments,
                conversationMetadata: conversationMetadata,
                environment: environment,
                responseFormat: responseFormat
            )
        )
    }
}
