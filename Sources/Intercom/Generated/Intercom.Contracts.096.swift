import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversations.Attribute {
    public struct Option: Sendable {
        package let contract: IntercomContracts.API
        package let id: Int64
        package let optionId: String
    }
}

extension Intercom.Path.Conversations.Attribute {
    public func option(_ optionId: String) -> Intercom.Path.Conversations.Attribute.Option { .init(contract: contract, id: id, optionId: optionId) }
}

extension Intercom.Path.Conversations.Attribute.Option {
    public func update(label: String) async throws(Intercom.Failure) -> Intercom.ConversationAttribute {
        try await self.contract.conversations.attributes.options.update(id: self.id, optionId: self.optionId, IntercomContracts2.Conversations.Attributes.Options.Request.Update(label: label))
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.ConversationAttribute { try await self.contract.conversations.attributes.options.delete(id: self.id, optionId: self.optionId) }
}
