import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Article {
    public struct Versions: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
    }
}

extension Intercom.Path.Article {
    public var versions: Intercom.Path.Article.Versions { .init(contract: contract, articleId: articleId) }
}

extension Intercom.Path.Article.Versions {
    public func list(page: Int64? = nil, perPage: Int64? = nil, locale: String? = nil) async throws(Intercom.Failure) -> Intercom.ArticleVersionList {
        try await self.contract.articles.versions.list(articleId: self.articleId, IntercomContracts1.Articles.Versions.Request.ListQuery(page: page, perPage: perPage, locale: locale))
    }
}
