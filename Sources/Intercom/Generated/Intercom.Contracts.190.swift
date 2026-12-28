import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversation {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var tags: Intercom.Path.Conversation.Tags { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.Tags {
    public func create(id: String, adminId: String) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.conversations.tags.create(conversationId: self.conversationId, IntercomContracts2.Conversations.Tags.Request.Create(id: id, adminId: adminId))
    }
}
