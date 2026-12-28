import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai.ExternalPage {
    public struct Tags: Sendable {
        package let contract: IntercomContracts.API
        package let externalPageId: String
    }
}

extension Intercom.Path.Ai.ExternalPage {
    public var tags: Intercom.Path.Ai.ExternalPage.Tags { .init(contract: contract, externalPageId: externalPageId) }
}

extension Intercom.Path.Ai.ExternalPage.Tags {
    public func create(id: String, adminId: String? = nil) async throws(Intercom.Failure) -> Intercom.Tag {
        try await self.contract.ai.externalPages.tags.create(externalPageId: self.externalPageId, IntercomContracts1.Ai.ExternalPages.Tags.Request.Create(id: id, adminId: adminId))
    }
}
