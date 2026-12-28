import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversation {
    public struct Contact: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
        package let contactId: String
    }
}

extension Intercom.Path.Conversation {
    public func contact(_ contactId: String) -> Intercom.Path.Conversation.Contact { .init(contract: contract, conversationId: conversationId, contactId: contactId) }
}

extension Intercom.Path.Conversation.Contact {
    public func delete(adminId: String) async throws(Intercom.Failure) -> Intercom.ConversationParticipantsResponse {
        try await self.contract.conversations.customers.delete(
            conversationId: self.conversationId,
            contactId: self.contactId,
            IntercomContracts2.Conversations.Customers.Request.Delete(adminId: adminId)
        )
    }
}
