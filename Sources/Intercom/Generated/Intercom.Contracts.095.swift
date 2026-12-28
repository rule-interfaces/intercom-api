import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversations.Attribute {
    public struct Options: Sendable {
        package let contract: IntercomContracts.API
        package let id: Int64
    }
}

extension Intercom.Path.Conversations.Attribute {
    public var options: Intercom.Path.Conversations.Attribute.Options { .init(contract: contract, id: id) }
}

extension Intercom.Path.Conversations.Attribute.Options {
    public func create(label: String) async throws(Intercom.Failure) -> Intercom.ConversationAttribute {
        try await self.contract.conversations.attributes.options.create(id: self.id, IntercomContracts2.Conversations.Attributes.Options.Request.Create(label: label))
    }
}
