public import Coder
public import IETF_RFC_3986
public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Conversations: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var conversations: Intercom.Path.Conversations { .init(contract: contract) }
}

extension Intercom.Path.Conversations {
    public func list(perPage: Int64? = nil, startingAfter: String? = nil, includeMonitors: Bool? = nil, includeScorecards: Bool? = nil) async throws(Intercom.Failure) -> Intercom.ConversationList {
        try await self.contract.conversations.list(
            IntercomContracts2.Conversations.Request.ListQuery(perPage: perPage, startingAfter: startingAfter, includeMonitors: includeMonitors, includeScorecards: includeScorecards)
        )
    }

    public func create(
        from: IntercomContracts2.Conversations.Request.Create.From,
        body: String,
        subject: String? = nil,
        attachmentUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        createdAt: Int64? = nil,
        messageType: String? = nil,
        brandId: String? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts2.Conversations.ReplyValues.Create {
        try await self.contract.conversations.create(
            IntercomContracts2.Conversations.Request.Create(from: from, body: body, subject: subject, attachmentUrls: attachmentUrls, createdAt: createdAt, messageType: messageType, brandId: brandId)
        )
    }
}
