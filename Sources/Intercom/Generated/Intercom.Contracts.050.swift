public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Escalate: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var escalate: Intercom.Path.Fin.Escalate { .init(contract: contract) }
}

extension Intercom.Path.Fin.Escalate {
    public func create(conversationId: String? = nil, user: Intercom.FinAgentUser? = nil, context: String? = nil) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Escalate.Reply.Create {
        try await self.contract.fin.escalate.create(IntercomContracts1.Fin.Escalate.Request.Create(conversationId: conversationId, user: user, context: context))
    }
}
