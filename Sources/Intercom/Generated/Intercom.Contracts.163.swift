import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct InternalArticle: Sendable {
        package let contract: IntercomContracts.API
        package let internalArticleId: Int64
    }
}

extension Intercom.Path {
    public func internalArticle(_ internalArticleId: Int64) -> Intercom.Path.InternalArticle { .init(contract: contract, internalArticleId: internalArticleId) }
}

extension Intercom.Path.InternalArticle {
    public func get() async throws(Intercom.Failure) -> Intercom.InternalArticle { try await self.contract.internalArticles.get(internalArticleId: self.internalArticleId) }

    public func update(
        title: String? = nil,
        body: String? = nil,
        bodyMarkdown: String? = nil,
        jsonBlocks: [JSON]? = nil,
        locale: String? = nil,
        authorId: Int64? = nil,
        ownerId: Int64? = nil,
        folderId: Int64? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.InternalArticle {
        try await self.contract.internalArticles.update(
            internalArticleId: self.internalArticleId,
            IntercomContracts1.InternalArticles.Request.Update(
                title: title,
                body: body,
                bodyMarkdown: bodyMarkdown,
                jsonBlocks: jsonBlocks,
                locale: locale,
                authorId: authorId,
                ownerId: ownerId,
                folderId: folderId,
                audienceIds: audienceIds,
                aiChatbotAvailability: aiChatbotAvailability,
                aiCopilotAvailability: aiCopilotAvailability,
                aiSalesAgentAvailability: aiSalesAgentAvailability
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedInternalArticleObject { try await self.contract.internalArticles.delete(internalArticleId: self.internalArticleId) }
}
