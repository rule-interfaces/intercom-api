import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversations.Stream {
    public struct Token: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations.Stream {
    public var token: Intercom.Path.Conversations.Stream.Token { .init(contract: contract) }
}

extension Intercom.Path.Conversations.Stream.Token {
    public func create(externalId: String) async throws(Intercom.Failure) -> Intercom.ConversationStreamToken {
        try await self.contract.conversations.stream.token.create(IntercomContracts2.Conversations.Stream.Token.Request.Create(externalId: externalId))
    }

    public func delete(externalId: String) async throws(Intercom.Failure) {
        try await self.contract.conversations.stream.token.delete(IntercomContracts2.Conversations.Stream.Token.Request.DeleteQuery(externalId: externalId))
    }
}
