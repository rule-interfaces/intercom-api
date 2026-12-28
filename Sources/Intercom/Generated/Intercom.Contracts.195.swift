import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversation {
    public struct SideConversations: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var sideConversations: Intercom.Path.Conversation.SideConversations { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.SideConversations {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.SideConversationList {
        try await self.contract.conversations.sideConversations.list(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.SideConversations.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}
