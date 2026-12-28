public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Calls {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Calls {
    public var search: Intercom.Path.Calls.Search { .init(contract: contract) }
}

extension Intercom.Path.Calls.Search {
    public func create(conversationIds: [String]) async throws(Intercom.Failure) -> IntercomContracts2.Calls.Search.Reply.Create {
        try await self.contract.calls.search.create(IntercomContracts2.Calls.Search.Request.Create(conversationIds: conversationIds))
    }
}
