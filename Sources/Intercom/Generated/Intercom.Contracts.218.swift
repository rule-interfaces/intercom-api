public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct TicketType: Sendable {
        package let contract: IntercomContracts.API
        package let ticketTypeId: String
    }
}

extension Intercom.Path {
    public func ticketType(_ ticketTypeId: String) -> Intercom.Path.TicketType { .init(contract: contract, ticketTypeId: ticketTypeId) }
}

extension Intercom.Path.TicketType {
    public func get() async throws(Intercom.Failure) -> Intercom.TicketType? { try await self.contract.ticketTypes.get(ticketTypeId: self.ticketTypeId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        category: IntercomContracts2.TicketTypes.Request.Update.Category? = nil,
        icon: String? = nil,
        archived: Bool? = nil,
        isInternal: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketType? {
        try await self.contract.ticketTypes.update(
            ticketTypeId: self.ticketTypeId,
            IntercomContracts2.TicketTypes.Request.Update(name: name, description: description, category: category, icon: icon, archived: archived, isInternal: isInternal)
        )
    }
}
