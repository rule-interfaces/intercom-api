import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversation {
    public struct TeamHandlingSegments: Sendable {
        package let contract: IntercomContracts.API
        package let conversationId: String
    }
}

extension Intercom.Path.Conversation {
    public var teamHandlingSegments: Intercom.Path.Conversation.TeamHandlingSegments { .init(contract: contract, conversationId: conversationId) }
}

extension Intercom.Path.Conversation.TeamHandlingSegments {
    public func get() async throws(Intercom.Failure) -> Intercom.TeamHandlingSegmentList { try await self.contract.conversations.teamHandlingSegments.get(conversationId: self.conversationId) }
}
