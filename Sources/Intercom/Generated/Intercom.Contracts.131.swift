public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Tickets: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var tickets: Intercom.Path.Tickets { .init(contract: contract) }
}

extension Intercom.Path.Tickets {
    public func create(
        ticketTypeId: String,
        skipNotifications: Bool? = nil,
        contacts: [IntercomContracts2.Tickets.Request.Create.Contacts]? = nil,
        conversationToLinkId: String? = nil,
        companyId: String? = nil,
        createdAt: Int64? = nil,
        ticketAttributes: [String: IntercomContracts2.Tickets.Request.Create.TicketAttributes]? = nil,
        assignment: IntercomContracts2.Tickets.Request.Create.Assignment? = nil,
        channel: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.Ticket? {
        try await self.contract.tickets.create(
            IntercomContracts2.Tickets.Request.Create(
                ticketTypeId: ticketTypeId,
                skipNotifications: skipNotifications,
                contacts: contacts,
                conversationToLinkId: conversationToLinkId,
                companyId: companyId,
                createdAt: createdAt,
                ticketAttributes: ticketAttributes,
                assignment: assignment,
                channel: channel
            )
        )
    }
}
