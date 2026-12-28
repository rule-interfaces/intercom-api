public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Tickets {
    public struct Enqueue: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Tickets {
    public var enqueue: Intercom.Path.Tickets.Enqueue { .init(contract: contract) }
}

extension Intercom.Path.Tickets.Enqueue {
    public func create(
        ticketTypeId: String,
        skipNotifications: Bool? = nil,
        contacts: [IntercomContracts2.Tickets.Enqueue.Request.Create.Contacts]? = nil,
        conversationToLinkId: String? = nil,
        companyId: String? = nil,
        createdAt: Int64? = nil,
        ticketAttributes: [String: IntercomContracts2.Tickets.Enqueue.Request.Create.TicketAttributes]? = nil,
        assignment: IntercomContracts2.Tickets.Enqueue.Request.Create.Assignment? = nil,
        channel: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.Jobs {
        try await self.contract.tickets.enqueue.create(
            IntercomContracts2.Tickets.Enqueue.Request.Create(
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
