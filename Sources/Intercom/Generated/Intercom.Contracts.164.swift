import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.InternalArticle {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let internalArticleId: Int64
    }
}

extension Intercom.Path.InternalArticle {
    public var tags: Intercom.Path.InternalArticle.Tags { .init(contract: contract, internalArticleId: internalArticleId) }
}

extension Intercom.Path.InternalArticle.Tags {
    public func create(id: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.internalArticles.tags.create(internalArticleId: self.internalArticleId, IntercomContracts1.InternalArticles.Tags.Request.Create(id: id, adminId: adminId))
    }
}
