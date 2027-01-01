public import Intercom_Contracts_2
public import Intercom_Types_1

extension Intercom.Path.Conversations {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations {
    public var search: Intercom.Path.Conversations.Search { .init(contract: contract) }
}

extension Intercom.Path.Conversations.Search {
    public func create(
        query: IntercomContracts2.Conversations.Search.Request.Create.Query,
        includeMonitors: Bool? = nil,
        includeScorecards: Bool? = nil,
        pagination: Intercom.StartingAfterPaging? = nil,
        sort: IntercomContracts2.Conversations.Search.Request.Create.Sort? = nil
    ) async throws(Intercom.Failure) -> Intercom.ConversationList {
        try await self.contract.conversations.search.create(
            IntercomContracts2.Conversations.Search.Request.CreateQuery(includeMonitors: includeMonitors, includeScorecards: includeScorecards),
            IntercomContracts2.Conversations.Search.Request.Create(query: query, pagination: pagination, sort: sort)
        )
    }
}
