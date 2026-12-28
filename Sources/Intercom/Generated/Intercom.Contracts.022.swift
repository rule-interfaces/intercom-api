public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Articles {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Articles {
    public var search: Intercom.Path.Articles.Search { .init(contract: contract) }
}

extension Intercom.Path.Articles.Search {
    public func get(
        phrase: String? = nil,
        state: IntercomContracts1.Articles.Search.Request.GetQuery.State? = nil,
        helpCenterId: Int64? = nil,
        highlight: Bool? = nil,
        locale: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.ArticleSearchResponse {
        try await self.contract.articles.search.get(
            IntercomContracts1.Articles.Search.Request.GetQuery(phrase: phrase, state: state, helpCenterId: helpCenterId, highlight: highlight, locale: locale, page: page, perPage: perPage)
        )
    }
}
