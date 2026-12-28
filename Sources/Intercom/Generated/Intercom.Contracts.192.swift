import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversation {
    public struct HandlingEvents: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var handlingEvents: Intercom.Path.Conversation.HandlingEvents { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.HandlingEvents {
    public func get() async throws(Intercom.Failure) -> Intercom.HandlingEventList { try await self.contract.conversations.handlingEvents.get(conversationId: self.conversationId) }
}
