import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversation {
    public struct Customers: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var customers: Intercom.Path.Conversation.Customers { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.Customers {
    public func create(
        adminId: String? = nil,
        intercomUserId: String? = nil,
        userId: String? = nil,
        email: String? = nil,
        customer: Intercom.CustomerRequest? = nil
    ) async throws(Intercom.Failure) -> Intercom.ConversationParticipantsResponse {
        try await self.contract.conversations.customers.create(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.Customers.Request.Create(adminId: adminId, intercomUserId: intercomUserId, userId: userId, email: email, customer: customer)
        )
    }
}
