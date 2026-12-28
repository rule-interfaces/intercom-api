import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.InternalArticle {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let internalArticleId: Int64
        package let id: String
    }
}

extension Intercom.Path.InternalArticle {
    public func tag(_ id: String) -> Intercom.Path.InternalArticle.Tag { .init(contract: contract, internalArticleId: internalArticleId, id: id) }
}

extension Intercom.Path.InternalArticle.Tag {
    public func delete(adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.internalArticles.tags.delete(internalArticleId: self.internalArticleId, id: self.id, IntercomContracts1.InternalArticles.Tags.Request.DeleteQuery(adminId: adminId))
    }
}
