import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ticket {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let ticketId: String
        package let tagId: String
    }
}

extension Intercom.Path.Ticket {
    public func tag(_ tagId: String) -> Intercom.Path.Ticket.Tag { .init(contract: contract, ticketId: ticketId, tagId: tagId) }
}

extension Intercom.Path.Ticket.Tag {
    public func delete(adminId: String) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.tickets.tags.delete(ticketId: self.ticketId, tagId: self.tagId, IntercomContracts2.Tickets.Tags.Request.Delete(adminId: adminId))
    }
}
