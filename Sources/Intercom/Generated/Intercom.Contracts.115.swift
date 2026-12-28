import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.News {
    public struct Newsfeeds: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.News {
    public var newsfeeds: Intercom.Path.News.Newsfeeds { .init(contract: contract) }
}

extension Intercom.Path.News.Newsfeeds {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.PaginatedResponse {
        try await self.contract.news.newsfeeds.list(IntercomContracts2.News.Newsfeeds.Request.ListQuery(page: page, perPage: perPage))
    }
}
