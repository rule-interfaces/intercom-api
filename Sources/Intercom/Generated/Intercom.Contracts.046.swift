public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Fin {
    public struct Csat: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var csat: Intercom.Path.Fin.Csat { .init(contract: contract) }
}

extension Intercom.Path.Fin.Csat {
    public func create(
        conversationId: String,
        rating: IntercomContracts1.Fin.Csat.Request.Create.Rating,
        remark: String? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Csat.Reply.Create {
        try await self.contract.fin.csat.create(IntercomContracts1.Fin.Csat.Request.Create(conversationId: conversationId, rating: rating, remark: remark))
    }
}
