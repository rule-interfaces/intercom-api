import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai.ExternalPage {
    public struct Tag: Sendable {
        package let contract: IntercomContracts.API
        package let externalPageId: String
        package let id: String
    }
}

extension Intercom.Path.Ai.ExternalPage {
    public func tag(_ id: String) -> Intercom.Path.Ai.ExternalPage.Tag { .init(contract: contract, externalPageId: externalPageId, id: id) }
}

extension Intercom.Path.Ai.ExternalPage.Tag {
    public func delete() async throws(Intercom.Failure) -> Intercom.Tag { try await self.contract.ai.externalPages.tags.delete(externalPageId: self.externalPageId, id: self.id) }
}
