public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai {
    public struct ContentImportSource: Sendable {
        package let contract: IntercomContracts.API
        package let sourceId: String
    }
}

extension Intercom.Path.Ai {
    public func contentImportSource(_ sourceId: String) -> Intercom.Path.Ai.ContentImportSource { .init(contract: contract, sourceId: sourceId) }
}

extension Intercom.Path.Ai.ContentImportSource {
    public func get() async throws(Intercom.Failure) -> Intercom.ContentImportSource { try await self.contract.ai.contentImportSources.get(sourceId: self.sourceId) }

    public func update(
        syncBehavior: IntercomContracts1.Ai.ContentImportSources.Request.Update.SyncBehavior,
        url: String,
        status: IntercomContracts1.Ai.ContentImportSources.Request.Update.Status? = nil,
        audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Update.AudienceIds? = nil,
        applyAudienceToExistingContent: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentImportSource {
        try await self.contract.ai.contentImportSources.update(
            sourceId: self.sourceId,
            IntercomContracts1.Ai.ContentImportSources.Request.Update(
                syncBehavior: syncBehavior,
                url: url,
                status: status,
                audienceIds: audienceIds,
                applyAudienceToExistingContent: applyAudienceToExistingContent
            )
        )
    }

    public func delete() async throws(Intercom.Failure) { try await self.contract.ai.contentImportSources.delete(sourceId: self.sourceId) }
}
