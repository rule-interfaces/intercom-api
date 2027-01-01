public import Form
public import Intercom_Contracts_2
public import Intercom_Types_1

extension Intercom.Path {
    public struct Conversation: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path {
    public func conversation(_ conversationId: String) -> Intercom.Path.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation {
    public func get(
        displayAs: String? = nil,
        includeTranslations: Bool? = nil,
        includeEmailHistory: Bool? = nil,
        partsCreatedAfter: Int64? = nil,
        partsCreatedBefore: Int64? = nil,
        includeMonitors: Bool? = nil,
        includeScorecards: Bool? = nil,
        includePartTypes: Intercom.Joined<String>? = nil,
        excludePartTypes: Intercom.Joined<String>? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.conversations.get(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.Request.GetQuery(
                displayAs: displayAs,
                includeTranslations: includeTranslations,
                includeEmailHistory: includeEmailHistory,
                partsCreatedAfter: partsCreatedAfter,
                partsCreatedBefore: partsCreatedBefore,
                includeMonitors: includeMonitors,
                includeScorecards: includeScorecards,
                includePartTypes: includePartTypes,
                excludePartTypes: excludePartTypes,
                page: page,
                perPage: perPage
            )
        )
    }

    public func update(
        displayAs: String? = nil,
        read: Bool? = nil,
        title: String? = nil,
        customAttributes: [String: IntercomContracts2.Conversations.Request.Update.CustomAttributes]? = nil,
        companyId: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.conversations.update(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.Request.UpdateQuery(displayAs: displayAs),
            IntercomContracts2.Conversations.Request.Update(read: read, title: title, customAttributes: customAttributes, companyId: companyId)
        )
    }

    public func delete(retainMetrics: Bool? = nil) async throws(Intercom.Failure) -> Intercom.ConversationDeleted {
        try await self.contract.conversations.delete(conversationId: self.conversationId, IntercomContracts2.Conversations.Request.DeleteQuery(retainMetrics: retainMetrics))
    }

    public func reply(_ request: Intercom.ReplyConversationRequest) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.conversations.reply(conversationId: self.conversationId, request)
    }

    public func manage(_ request: IntercomContracts2.Conversations.Request.ManageBody) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.conversations.manage(conversationId: self.conversationId, request)
    }

    public func rating(intercomUserId: String, rating: Int64, remark: String? = nil) async throws(Intercom.Failure) -> Intercom.RatedConversation {
        try await self.contract.conversations.rating(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.Request.Rating(intercomUserId: intercomUserId, rating: rating, remark: remark)
        )
    }

    public func convert(
        ticketTypeId: String,
        ticketStateId: String? = nil,
        attributes: [String: IntercomContracts2.Conversations.Request.Convert.Attributes]? = nil
    ) async throws(Intercom.Failure) -> Intercom.Ticket? {
        try await self.contract.conversations.convert(
            conversationId: self.conversationId,
            IntercomContracts2.Conversations.Request.Convert(ticketTypeId: ticketTypeId, ticketStateId: ticketStateId, attributes: attributes)
        )
    }

    public func merge(mergeIntoConversationId: Int64) async throws(Intercom.Failure) -> Intercom.Conversation {
        try await self.contract.conversations.merge(conversationId: self.conversationId, IntercomContracts2.Conversations.Request.Merge(mergeIntoConversationId: mergeIntoConversationId))
    }
}
