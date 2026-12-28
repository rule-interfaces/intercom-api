import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.ContentSnippet {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let contentSnippetId: String
    }
}

extension Intercom.Path.ContentSnippet {
    public var tags: Intercom.Path.ContentSnippet.Tags { .init(contract: contract, contentSnippetId: contentSnippetId) }
}

extension Intercom.Path.ContentSnippet.Tags {
    public func create(id: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.contentSnippets.tags.create(contentSnippetId: self.contentSnippetId, IntercomContracts2.ContentSnippets.Tags.Request.Create(id: id, adminId: adminId))
    }
}
