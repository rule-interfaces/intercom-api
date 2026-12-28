public import Coder
public import IETF_RFC_3986
public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.News {
    public struct NewsItem: Sendable {
        package let contract: IntercomContracts.API
        package let newsItemId: Int64
    }
}

extension Intercom.Path.News {
    public func newsItem(_ newsItemId: Int64) -> Intercom.Path.News.NewsItem { .init(contract: contract, newsItemId: newsItemId) }
}

extension Intercom.Path.News.NewsItem {
    public func get() async throws(Intercom.Failure) -> Intercom.NewsItem { try await self.contract.news.newsItems.get(newsItemId: self.newsItemId) }

    public func update(
        senderId: Int64,
        title: String? = nil,
        body: String? = nil,
        state: IntercomContracts2.News.NewsItems.Request.Update.State? = nil,
        deliverSilently: Bool? = nil,
        labels: [String]? = nil,
        coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        reactions: [String]? = nil,
        newsfeedAssignments: [Intercom.NewsfeedAssignment]? = nil
    ) async throws(Intercom.Failure) -> Intercom.NewsItem {
        try await self.contract.news.newsItems.update(
            newsItemId: self.newsItemId,
            IntercomContracts2.News.NewsItems.Request.Update(
                senderId: senderId,
                title: title,
                body: body,
                state: state,
                deliverSilently: deliverSilently,
                labels: labels,
                coverImageUrl: coverImageUrl,
                reactions: reactions,
                newsfeedAssignments: newsfeedAssignments
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedObject { try await self.contract.news.newsItems.delete(newsItemId: self.newsItemId) }
}
