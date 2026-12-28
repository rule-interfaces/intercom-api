import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Ticket {
    public struct LinkedConversation: Sendable {
        package let contract: IntercomContracts.API
        package let ticketId: String
        package let id: String
    }
}

extension Intercom.Path.Ticket {
    public func linkedConversation(_ id: String) -> Intercom.Path.Ticket.LinkedConversation { .init(contract: contract, ticketId: ticketId, id: id) }
}

extension Intercom.Path.Ticket.LinkedConversation {
    public func delete() async throws(Intercom.Failure) -> Intercom.Conversation { try await self.contract.tickets.linkedConversations.delete(ticketId: self.ticketId, id: self.id) }
}
