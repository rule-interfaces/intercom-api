import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Messages {
    public struct Status: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Messages {
    public var status: Intercom.Path.Messages.Status { .init(contract: contract) }
}

extension Intercom.Path.Messages.Status {
    public func list(rulesetId: String, perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.WhatsappMessageStatusList {
        try await self.contract.messages.status.list(IntercomContracts2.Messages.Status.Request.ListQuery(rulesetId: rulesetId, perPage: perPage, startingAfter: startingAfter))
    }
}
