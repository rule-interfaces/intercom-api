import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversations {
    public struct Attributes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations {
    public var attributes: Intercom.Path.Conversations.Attributes { .init(contract: contract) }
}

extension Intercom.Path.Conversations.Attributes {
    public func get(includeArchived: Bool? = nil) async throws(Intercom.Failure) -> Intercom.ConversationAttributeList {
        try await self.contract.conversations.attributes.get(IntercomContracts2.Conversations.Attributes.Request.GetQuery(includeArchived: includeArchived))
    }

    public func create(_ request: Intercom.CreateConversationAttributeRequest) async throws(Intercom.Failure) -> Intercom.ConversationAttribute {
        try await self.contract.conversations.attributes.create(request)
    }
}
