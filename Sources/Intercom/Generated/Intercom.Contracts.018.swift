import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Ai {
    public struct ExternalPage: Sendable {
        package let contract: IntercomContracts.API
        package let externalPageId: String
    }
}

extension Intercom.Path.Ai {
    public func externalPage(_ externalPageId: String) -> Intercom.Path.Ai.ExternalPage { .init(contract: contract, externalPageId: externalPageId) }
}

extension Intercom.Path.Ai.ExternalPage {
    public func get() async throws(Intercom.Failure) -> Intercom.ExternalPage { try await self.contract.ai.externalPages.get(externalPageId: self.externalPageId) }

    public func update(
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
        try await self.contract.ai.externalPages.update(
            externalPageId: self.externalPageId,
            IntercomContracts1.Ai.ExternalPages.Request.Update(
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

    public func delete() async throws(Intercom.Failure) -> Intercom.ExternalPage { try await self.contract.ai.externalPages.delete(externalPageId: self.externalPageId) }
}
