import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Article {
    public struct Version: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
        package let id: String
    }
}

extension Intercom.Path.Article {
    public func version(_ id: String) -> Intercom.Path.Article.Version { .init(contract: contract, articleId: articleId, id: id) }
}

extension Intercom.Path.Article.Version {
    public func get(locale: String? = nil) async throws(Intercom.Failure) -> Intercom.ArticleVersion {
        try await self.contract.articles.versions.get(articleId: self.articleId, id: self.id, IntercomContracts1.Articles.Versions.Request.GetQuery(locale: locale))
    }
}
