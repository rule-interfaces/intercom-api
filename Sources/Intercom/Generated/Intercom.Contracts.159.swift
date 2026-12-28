import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Article {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
        package let id: String
    }
}

extension Intercom.Path.Article {
    public func tag(_ id: String) -> Intercom.Path.Article.Tag { .init(contract: contract, articleId: articleId, id: id) }
}

extension Intercom.Path.Article.Tag {
    public func delete() async throws(Intercom.Failure) -> Intercom.Tag { try await self.contract.articles.tags.delete(articleId: self.articleId, id: self.id) }
}
