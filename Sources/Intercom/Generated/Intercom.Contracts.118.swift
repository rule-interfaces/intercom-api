import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.News.Newsfeed {
    public struct Items: Sendable {
        package let contract: IntercomContracts.API
        package let newsfeedId: String
    }
}

extension Intercom.Path.News.Newsfeed {
    public var items: Intercom.Path.News.Newsfeed.Items { .init(contract: contract, newsfeedId: newsfeedId) }
}

extension Intercom.Path.News.Newsfeed.Items {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.PaginatedResponse {
        try await self.contract.news.newsfeeds.items.list(newsfeedId: self.newsfeedId, IntercomContracts2.News.Newsfeeds.Items.Request.ListQuery(page: page, perPage: perPage))
    }
}
