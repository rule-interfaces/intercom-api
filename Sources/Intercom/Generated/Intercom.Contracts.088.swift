public import Intercom_Contracts_2
public import Intercom_Types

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
        _ query: IntercomContracts2.Conversations.Search.Request.CreateQuery,
        _ request: IntercomContracts2.Conversations.Search.Request.Create
    ) async throws(Intercom.Failure) -> Intercom.ConversationList {
        try await self.contract.conversations.search.create(query, request)
    }
}
