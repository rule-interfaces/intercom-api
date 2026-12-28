import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct ContentSnippet: Sendable {
        package let contract: IntercomContracts.API
        package let contentSnippetId: String
    }
}

extension Intercom.Path {
    public func contentSnippet(_ contentSnippetId: String) -> Intercom.Path.ContentSnippet { .init(contract: contract, contentSnippetId: contentSnippetId) }
}

extension Intercom.Path.ContentSnippet {
    public func get() async throws(Intercom.Failure) -> Intercom.ContentSnippet { try await self.contract.contentSnippets.get(contentSnippetId: self.contentSnippetId) }

    public func update(
        title: String? = nil,
        jsonBlocks: [JSON]? = nil,
        bodyMarkdown: String? = nil,
        locale: String? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentSnippet {
        try await self.contract.contentSnippets.update(
            contentSnippetId: self.contentSnippetId,
            IntercomContracts2.ContentSnippets.Request.Update(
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

    public func delete() async throws(Intercom.Failure) { try await self.contract.contentSnippets.delete(contentSnippetId: self.contentSnippetId) }
}
