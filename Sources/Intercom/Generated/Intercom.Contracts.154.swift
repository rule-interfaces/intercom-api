public import Coder
public import IETF_RFC_3339
public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Article: Sendable {
        package let contract: IntercomContracts.API
        package let articleId: Int64
    }
}

extension Intercom.Path {
    public func article(_ articleId: Int64) -> Intercom.Path.Article { .init(contract: contract, articleId: articleId) }
}

extension Intercom.Path.Article {
    public func get() async throws(Intercom.Failure) -> Intercom.Article { try await self.contract.articles.get(articleId: self.articleId) }

    public func update(
        title: String? = nil,
        description: String? = nil,
        body: String? = nil,
        bodyMarkdown: String? = nil,
        authorId: Int64? = nil,
        state: IntercomContracts1.Articles.Request.Update.State? = nil,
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
        try await self.contract.articles.update(
            articleId: self.articleId,
            IntercomContracts1.Articles.Request.Update(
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

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedArticleObject { try await self.contract.articles.delete(articleId: self.articleId) }
}
