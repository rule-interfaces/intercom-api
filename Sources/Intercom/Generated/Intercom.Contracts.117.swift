import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.News {
    public struct Newsfeed: Sendable {
        package let contract: IntercomContracts.API
        package let newsfeedId: String
    }
}

extension Intercom.Path.News {
    public func newsfeed(_ newsfeedId: String) -> Intercom.Path.News.Newsfeed { .init(contract: contract, newsfeedId: newsfeedId) }
}

extension Intercom.Path.News.Newsfeed {
    public func get() async throws(Intercom.Failure) -> Intercom.Newsfeed { try await self.contract.news.newsfeeds.get(newsfeedId: self.newsfeedId) }
}
