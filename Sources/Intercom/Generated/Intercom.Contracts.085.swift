import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct ContentSnippets: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var contentSnippets: Intercom.Path.ContentSnippets { .init(contract: contract) }
}

extension Intercom.Path.ContentSnippets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.ContentSnippetList {
        try await self.contract.contentSnippets.list(IntercomContracts2.ContentSnippets.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        title: String,
        jsonBlocks: [JSON]? = nil,
        bodyMarkdown: String? = nil,
        locale: String? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentSnippet {
        try await self.contract.contentSnippets.create(
            IntercomContracts2.ContentSnippets.Request.Create(
                title: title,
                jsonBlocks: jsonBlocks,
                bodyMarkdown: bodyMarkdown,
                locale: locale,
                audienceIds: audienceIds,
                aiChatbotAvailability: aiChatbotAvailability,
                aiCopilotAvailability: aiCopilotAvailability,
                aiSalesAgentAvailability: aiSalesAgentAvailability
            )
        )
    }
}
