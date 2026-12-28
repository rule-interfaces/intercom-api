public import Coder
public import IETF_RFC_3986
public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.News {
    public struct NewsItems: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.News {
    public var newsItems: Intercom.Path.News.NewsItems { .init(contract: contract) }
}

extension Intercom.Path.News.NewsItems {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.PaginatedResponse {
        try await self.contract.news.newsItems.list(IntercomContracts2.News.NewsItems.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        title: String,
        senderId: Int64,
        body: String? = nil,
        state: IntercomContracts2.News.NewsItems.Request.Create.State? = nil,
        deliverSilently: Bool? = nil,
        labels: [String]? = nil,
        coverImageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        reactions: [String]? = nil,
        newsfeedAssignments: [Intercom.NewsfeedAssignment]? = nil
    ) async throws(Intercom.Failure) -> Intercom.NewsItem {
        try await self.contract.news.newsItems.create(
            IntercomContracts2.News.NewsItems.Request.Create(
                title: title,
                senderId: senderId,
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
}
