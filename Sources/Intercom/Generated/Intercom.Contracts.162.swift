public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct Procedure: Sendable {
        package let contract: IntercomContracts.API
        package let procedureId: String
    }
}

extension Intercom.Path {
    public func procedure(_ procedureId: String) -> Intercom.Path.Procedure { .init(contract: contract, procedureId: procedureId) }
}

extension Intercom.Path.Procedure {
    public func proactiveTrigger(
        user: IntercomContracts1.Procedures.Request.ProactiveTrigger.User,
        locale: String? = nil,
        context: JSON? = nil
    ) async throws(Intercom.Failure) -> Intercom.TriggerProcedureResponse {
        try await self.contract.procedures.proactiveTrigger(procedureId: self.procedureId, IntercomContracts1.Procedures.Request.ProactiveTrigger(user: user, locale: locale, context: context))
    }
}
