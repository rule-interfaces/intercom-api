import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Article.Draft {
    public struct Publish: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
    }
}

extension Intercom.Path.Article.Draft {
    public var publish: Intercom.Path.Article.Draft.Publish { .init(contract: contract, articleId: articleId) }
}

extension Intercom.Path.Article.Draft.Publish {
    public func create(locales: [String]? = nil, authorId: Int64? = nil) async throws(Intercom.Failure) -> Intercom.Article {
        try await self.contract.articles.draft.publish.create(articleId: self.articleId, IntercomContracts1.Articles.Draft.Publish.Request.Create(locales: locales, authorId: authorId))
    }
}
