import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversation {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
        package let tagId: String
    }
}

extension Intercom.Path.Conversation {
    public func tag(_ tagId: String) -> Intercom.Path.Conversation.Tag { .init(contract: contract, conversationId: conversationId, tagId: tagId) }
}

extension Intercom.Path.Conversation.Tag {
    public func delete(adminId: String) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.conversations.tags.delete(conversationId: self.conversationId, tagId: self.tagId, IntercomContracts2.Conversations.Tags.Request.Delete(adminId: adminId))
    }
}
