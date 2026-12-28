import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Ai {
    public struct ExternalPages: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Ai {
    public var externalPages: Intercom.Path.Ai.ExternalPages { .init(contract: contract) }
}

extension Intercom.Path.Ai.ExternalPages {
    public func list(page: Int64? = nil, perPage: Int64? = nil, sourceId: Int64? = nil, externalId: String? = nil) async throws(Intercom.Failure) -> Intercom.ExternalPagesList {
        try await self.contract.ai.externalPages.list(IntercomContracts1.Ai.ExternalPages.Request.ListQuery(page: page, perPage: perPage, sourceId: sourceId, externalId: externalId))
    }

    public func create(
        title: String,
        html: String,
        locale: String,
        sourceId: Int64,
        externalId: String,
        url: String? = nil,
        aiAgentAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil,
        audienceIds: [Int64]? = nil
    ) async throws(Intercom.Failure) -> Intercom.ExternalPage {
        try await self.contract.ai.externalPages.create(
            IntercomContracts1.Ai.ExternalPages.Request.Create(
                title: title,
                html: html,
                locale: locale,
                sourceId: sourceId,
                externalId: externalId,
                url: url,
                aiAgentAvailability: aiAgentAvailability,
                aiCopilotAvailability: aiCopilotAvailability,
                aiSalesAgentAvailability: aiSalesAgentAvailability,
                audienceIds: audienceIds
            )
        )
    }
}
