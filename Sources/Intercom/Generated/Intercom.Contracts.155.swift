import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Article {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
    }
}

extension Intercom.Path.Article {
    public var tags: Intercom.Path.Article.Tags { .init(contract: contract, articleId: articleId) }
}

extension Intercom.Path.Article.Tags {
    public func create(id: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.articles.tags.create(articleId: self.articleId, IntercomContracts1.Articles.Tags.Request.Create(id: id, adminId: adminId))
    }
}
