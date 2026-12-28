import Intercom_Contracts_1
public import Intercom_Types
public import JSON

extension Intercom.Path {
    public struct InternalArticles: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var internalArticles: Intercom.Path.InternalArticles { .init(contract: contract) }
}

extension Intercom.Path.InternalArticles {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.InternalArticleList {
        try await self.contract.internalArticles.list(IntercomContracts1.InternalArticles.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        title: String,
        authorId: Int64,
        ownerId: Int64,
        body: String? = nil,
        bodyMarkdown: String? = nil,
        jsonBlocks: [JSON]? = nil,
        locale: String? = nil,
        folderId: Int64? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil
    ) async throws(Intercom.Failure) -> Intercom.InternalArticle {
        try await self.contract.internalArticles.create(
            IntercomContracts1.InternalArticles.Request.Create(
                title: title,
                authorId: authorId,
                ownerId: ownerId,
                body: body,
                bodyMarkdown: bodyMarkdown,
                jsonBlocks: jsonBlocks,
                locale: locale,
                folderId: folderId,
                audienceIds: audienceIds,
                aiChatbotAvailability: aiChatbotAvailability,
                aiCopilotAvailability: aiCopilotAvailability,
                aiSalesAgentAvailability: aiSalesAgentAvailability
            )
        )
    }
}
