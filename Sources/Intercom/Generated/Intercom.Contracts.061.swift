import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.InternalArticles {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.InternalArticles {
    public var search: Intercom.Path.InternalArticles.Search { .init(contract: contract) }
}

extension Intercom.Path.InternalArticles.Search {
    public func list(folderId: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.InternalArticleSearchResponse {
        try await self.contract.internalArticles.search.list(IntercomContracts1.InternalArticles.Search.Request.ListQuery(folderId: folderId, page: page, perPage: perPage))
    }
}
