public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct TicketTypes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var ticketTypes: Intercom.Path.TicketTypes { .init(contract: contract) }
}

extension Intercom.Path.TicketTypes {
    public func get() async throws(Intercom.Failure) -> Intercom.TicketTypeList { try await self.contract.ticketTypes.get() }

    public func create(
        name: String,
        category: IntercomContracts2.TicketTypes.Request.Create.Category,
        description: String? = nil,
        icon: String? = nil,
        isInternal: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketType? {
        try await self.contract.ticketTypes.create(IntercomContracts2.TicketTypes.Request.Create(name: name, category: category, description: description, icon: icon, isInternal: isInternal))
    }
}
