import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct TicketStates: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var ticketStates: Intercom.Path.TicketStates { .init(contract: contract) }
}

extension Intercom.Path.TicketStates {
    public func get() async throws(Intercom.Failure) -> Intercom.TicketStateList { try await self.contract.ticketStates.get() }
}
