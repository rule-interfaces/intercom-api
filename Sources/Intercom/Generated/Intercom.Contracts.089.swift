import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Conversations {
    public struct Redact: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations {
    public var redact: Intercom.Path.Conversations.Redact { .init(contract: contract) }
}

extension Intercom.Path.Conversations.Redact {
    public func create(_ request: Intercom.RedactConversationRequest) async throws(Intercom.Failure) -> Intercom.Conversation { try await self.contract.conversations.redact.create(request) }
}
