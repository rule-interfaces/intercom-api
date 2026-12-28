public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversations {
    public struct Attribute: Sendable {
        package let contract: IntercomContracts.API
        package let id: Int64
    }
}

extension Intercom.Path.Conversations {
    public func attribute(_ id: Int64) -> Intercom.Path.Conversations.Attribute { .init(contract: contract, id: id) }
}

extension Intercom.Path.Conversations.Attribute {
    public func get() async throws(Intercom.Failure) -> Intercom.ConversationAttribute { try await self.contract.conversations.attributes.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        multiline: Bool? = nil,
        required: Bool? = nil,
        visibleToTeamIds: [String]? = nil,
        reference: IntercomContracts2.Conversations.Attributes.Request.Update.Reference? = nil
    ) async throws(Intercom.Failure) -> Intercom.ConversationAttribute {
        try await self.contract.conversations.attributes.update(
            id: self.id,
            IntercomContracts2.Conversations.Attributes.Request.Update(
                name: name,
                description: description,
                multiline: multiline,
                required: required,
                visibleToTeamIds: visibleToTeamIds,
                reference: reference
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.ConversationAttribute { try await self.contract.conversations.attributes.delete(id: self.id) }
}
