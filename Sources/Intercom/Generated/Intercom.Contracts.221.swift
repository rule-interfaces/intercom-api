public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct Ticket: Sendable {
        package let contract: IntercomContracts.API
        package let ticketId: String
    }
}

extension Intercom.Path {
    public func ticket(_ ticketId: String) -> Intercom.Path.Ticket { .init(contract: contract, ticketId: ticketId) }
}

extension Intercom.Path.Ticket {
    public func reply(
        messageType: IntercomContracts2.Tickets.Request.Reply.MessageType,
        type: IntercomContracts2.Tickets.Request.Reply.TypeValue,
        skipNotifications: Bool? = nil,
        intercomUserId: String? = nil,
        body: String? = nil,
        createdAt: Int64? = nil,
        attachmentUrls: IntercomContracts2.Tickets.Request.Reply.AttachmentUrls? = nil,
        replyOptions: IntercomContracts2.Tickets.Request.Reply.ReplyOptions? = nil,
        userId: String? = nil,
        email: String? = nil,
        adminId: String? = nil,
        attachmentFiles: [Intercom.ConversationAttachmentFiles]? = nil,
        crossPost: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketReply {
        try await self.contract.tickets.reply(
            ticketId: self.ticketId,
            IntercomContracts2.Tickets.Request.Reply(
                messageType: messageType,
                type: type,
                skipNotifications: skipNotifications,
                intercomUserId: intercomUserId,
                body: body,
                createdAt: createdAt,
                attachmentUrls: attachmentUrls,
                replyOptions: replyOptions,
                userId: userId,
                email: email,
                adminId: adminId,
                attachmentFiles: attachmentFiles,
                crossPost: crossPost
            )
        )
    }

    public func get() async throws(Intercom.Failure) -> Intercom.Ticket? { try await self.contract.tickets.get(ticketId: self.ticketId) }

    public func update(
        skipNotifications: Bool? = nil,
        ticketAttributes: JSON? = nil,
        ticketStateId: String? = nil,
        companyId: String? = nil,
        open: Bool? = nil,
        isShared: Bool? = nil,
        snoozedUntil: Int64? = nil,
        adminId: Int64? = nil,
        assigneeId: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.Ticket? {
        try await self.contract.tickets.update(
            ticketId: self.ticketId,
            IntercomContracts2.Tickets.Request.Update(
                skipNotifications: skipNotifications,
                ticketAttributes: ticketAttributes,
                ticketStateId: ticketStateId,
                companyId: companyId,
                open: open,
                isShared: isShared,
                snoozedUntil: snoozedUntil,
                adminId: adminId,
                assigneeId: assigneeId
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.TicketDeleted { try await self.contract.tickets.delete(ticketId: self.ticketId) }

    public func changeType(ticketTypeId: String, ticketStateId: String, ticketAttributes: JSON? = nil) async throws(Intercom.Failure) -> Intercom.Ticket? {
        try await self.contract.tickets.changeType(
            ticketId: self.ticketId,
            IntercomContracts2.Tickets.Request.ChangeType(ticketTypeId: ticketTypeId, ticketStateId: ticketStateId, ticketAttributes: ticketAttributes)
        )
    }
}
