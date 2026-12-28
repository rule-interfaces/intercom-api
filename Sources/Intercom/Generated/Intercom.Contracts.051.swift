public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Procedure: Sendable {
        package let contract: IntercomContracts.API
        package let procedureId: String
    }
}

extension Intercom.Path.Fin {
    public func procedure(_ procedureId: String) -> Intercom.Path.Fin.Procedure { .init(contract: contract, procedureId: procedureId) }
}

extension Intercom.Path.Fin.Procedure {
    public func run(
        conversationId: String,
        user: Intercom.FinAgentUser,
        message: IntercomContracts1.Fin.Procedures.Request.Run.Message? = nil,
        conversationMetadata: IntercomContracts1.Fin.Procedures.Request.Run.ConversationMetadata? = nil,
        environment: String? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Procedures.Reply.Run {
        try await self.contract.fin.procedures.run(
            procedureId: self.procedureId,
            IntercomContracts1.Fin.Procedures.Request.Run(conversationId: conversationId, user: user, message: message, conversationMetadata: conversationMetadata, environment: environment)
        )
    }
}
