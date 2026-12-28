public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai {
    public struct ContentImportSources: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Ai {
    public var contentImportSources: Intercom.Path.Ai.ContentImportSources { .init(contract: contract) }
}

extension Intercom.Path.Ai.ContentImportSources {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.ContentImportSourcesList {
        try await self.contract.ai.contentImportSources.list(IntercomContracts1.Ai.ContentImportSources.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        url: String,
        status: IntercomContracts1.Ai.ContentImportSources.Request.Create.Status? = nil,
        audienceIds: IntercomContracts1.Ai.ContentImportSources.Request.Create.AudienceIds? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentImportSource {
        try await self.contract.ai.contentImportSources.create(IntercomContracts1.Ai.ContentImportSources.Request.Create(url: url, status: status, audienceIds: audienceIds))
    }
}
