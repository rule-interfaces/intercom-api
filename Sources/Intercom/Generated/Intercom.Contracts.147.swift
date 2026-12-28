import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.FinVoice {
    public struct ConversationStep: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.FinVoice {
    public func conversation(_ conversationId: String) -> Intercom.Path.FinVoice.ConversationStep { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.FinVoice.ConversationStep {
    public func list() async throws(Intercom.Failure) -> [Intercom.AiCallResponse] { try await self.contract.finVoice.conversation.list(conversationId: self.conversationId) }
}
