public import Coder
public import IETF_RFC_3339
public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Articles: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var articles: Intercom.Path.Articles { .init(contract: contract) }
}

extension Intercom.Path.Articles {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.ArticleList {
        try await self.contract.articles.list(IntercomContracts1.Articles.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        title: String? = nil,
        description: String? = nil,
        body: String? = nil,
        bodyMarkdown: String? = nil,
        authorId: Int64? = nil,
        state: IntercomContracts1.Articles.Request.Create.State? = nil,
        parentId: Int64? = nil,
        parentIds: [Int64]? = nil,
        locale: String? = nil,
        translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>? = nil,
        folderId: Int64? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil,
        scheduledPublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledUnpublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Intercom.Failure) -> Intercom.Article {
        try await self.contract.articles.create(
            IntercomContracts1.Articles.Request.Create(
                title: title,
                description: description,
                body: body,
                bodyMarkdown: bodyMarkdown,
                authorId: authorId,
                state: state,
                parentId: parentId,
                parentIds: parentIds,
                locale: locale,
                translatedContent: translatedContent,
                folderId: folderId,
                audienceIds: audienceIds,
                aiChatbotAvailability: aiChatbotAvailability,
                aiCopilotAvailability: aiCopilotAvailability,
                aiSalesAgentAvailability: aiSalesAgentAvailability,
                scheduledPublishAt: scheduledPublishAt,
                scheduledUnpublishAt: scheduledUnpublishAt
            )
        )
    }
}
