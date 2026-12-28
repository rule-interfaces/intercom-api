import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversation {
    public struct HitlEvents: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var hitlEvents: Intercom.Path.Conversation.HitlEvents { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.HitlEvents {
    public func get() async throws(Intercom.Failure) -> Intercom.HitlEventList { try await self.contract.conversations.hitlEvents.get(conversationId: self.conversationId) }
}
