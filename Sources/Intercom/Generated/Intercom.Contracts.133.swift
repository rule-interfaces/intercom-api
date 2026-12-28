public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Tickets {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Tickets {
    public var search: Intercom.Path.Tickets.Search { .init(contract: contract) }
}

extension Intercom.Path.Tickets.Search {
    public func create(
        query: IntercomContracts2.Tickets.Search.Request.Create.Query,
        pagination: Intercom.StartingAfterPaging? = nil,
        sort: IntercomContracts2.Tickets.Search.Request.Create.Sort? = nil
    ) async throws(Intercom.Failure) -> Intercom.TicketList {
        try await self.contract.tickets.search.create(IntercomContracts2.Tickets.Search.Request.Create(query: query, pagination: pagination, sort: sort))
    }
}
