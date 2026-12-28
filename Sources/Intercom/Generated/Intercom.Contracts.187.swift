import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.ContentSnippet {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let contentSnippetId: String
        package let id: String
    }
}

extension Intercom.Path.ContentSnippet {
    public func tag(_ id: String) -> Intercom.Path.ContentSnippet.Tag { .init(contract: contract, contentSnippetId: contentSnippetId, id: id) }
}

extension Intercom.Path.ContentSnippet.Tag {
    public func delete(adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.contentSnippets.tags.delete(contentSnippetId: self.contentSnippetId, id: self.id, IntercomContracts2.ContentSnippets.Tags.Request.DeleteQuery(adminId: adminId))
    }
}
