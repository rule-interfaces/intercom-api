import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ticket {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let ticketId: String
    }
}

extension Intercom.Path.Ticket {
    public var tags: Intercom.Path.Ticket.Tags { .init(contract: contract, ticketId: ticketId) }
}

extension Intercom.Path.Ticket.Tags {
    public func create(id: String, adminId: String) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.tickets.tags.create(ticketId: self.ticketId, IntercomContracts2.Tickets.Tags.Request.Create(id: id, adminId: adminId))
    }
}
