public import Coder
public import IETF_RFC_3339
public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Article {
    public struct Draft: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
    }
}

extension Intercom.Path.Article {
    public var draft: Intercom.Path.Article.Draft { .init(contract: contract, articleId: articleId) }
}

extension Intercom.Path.Article.Draft {
    public func get() async throws(Intercom.Failure) -> Intercom.Article { try await self.contract.articles.draft.get(articleId: self.articleId) }

    public func replace(
        title: String? = nil,
        description: String? = nil,
        body: String? = nil,
        bodyMarkdown: String? = nil,
        authorId: Int64? = nil,
        state: IntercomContracts1.Articles.Draft.Request.Replace.State? = nil,
        parentId: String? = nil,
        parentIds: [Int64]? = nil,
        translatedContent: Intercom.Indirect<Intercom.ArticleTranslatedContent>? = nil,
        folderId: Int64? = nil,
        audienceIds: [Int64]? = nil,
        aiChatbotAvailability: Bool? = nil,
        aiCopilotAvailability: Bool? = nil,
        aiSalesAgentAvailability: Bool? = nil,
        scheduledPublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scheduledUnpublishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Intercom.Failure) -> Intercom.Article {
        try await self.contract.articles.draft.replace(
            articleId: self.articleId,
            IntercomContracts1.Articles.Draft.Request.Replace(
                title: title,
                description: description,
                body: body,
                bodyMarkdown: bodyMarkdown,
                authorId: authorId,
                state: state,
                parentId: parentId,
                parentIds: parentIds,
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
