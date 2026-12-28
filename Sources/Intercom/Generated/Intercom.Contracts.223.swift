import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Ticket {
    public struct LinkedConversations: Sendable {
        package let contract: IntercomContracts.API
        package let ticketId: String
    }
}

extension Intercom.Path.Ticket {
    public var linkedConversations: Intercom.Path.Ticket.LinkedConversations { .init(contract: contract, ticketId: ticketId) }
}

extension Intercom.Path.Ticket.LinkedConversations {
    public func create(conversationId: String) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.tickets.linkedConversations.create(ticketId: self.ticketId, IntercomContracts2.Tickets.LinkedConversations.Request.Create(conversationId: conversationId))
    }
}
