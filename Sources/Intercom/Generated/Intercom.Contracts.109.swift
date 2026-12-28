public import Intercom_Contracts_2
public import Intercom_Types
public import JSON

extension Intercom.Path {
    public struct Messages: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var messages: Intercom.Path.Messages { .init(contract: contract) }
}

extension Intercom.Path.Messages {
    public func create(
        messageType: IntercomContracts2.Messages.Request.Create.MessageType? = nil,
        subject: String? = nil,
        body: String? = nil,
        template: String? = nil,
        from: IntercomContracts2.Messages.Request.Create.From? = nil,
        to: IntercomContracts2.Messages.Request.Create.To? = nil,
        cc: IntercomContracts2.Messages.Request.Create.Cc? = nil,
        bcc: IntercomContracts2.Messages.Request.Create.Bcc? = nil,
        createdAt: Int64? = nil,
        createConversationWithoutContactReply: Bool? = nil,
        components: [JSON]? = nil,
        locale: String? = nil,
        brandId: String? = nil
    ) async throws(Intercom.Failure) -> Intercom.Message {
        try await self.contract.messages.create(
            IntercomContracts2.Messages.Request.Create(
                messageType: messageType,
                subject: subject,
                body: body,
                template: template,
                from: from,
                to: to,
                cc: cc,
                bcc: bcc,
                createdAt: createdAt,
                createConversationWithoutContactReply: createConversationWithoutContactReply,
                components: components,
                locale: locale,
                brandId: brandId
            )
        )
    }
}
