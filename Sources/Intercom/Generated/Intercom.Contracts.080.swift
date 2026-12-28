public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contacts {
    public struct External: Sendable {
        package let contract: IntercomContracts.API
        package let externalId: String
    }
}

extension Intercom.Path.Contacts {
    public func external(_ externalId: String) -> Intercom.Path.Contacts.External { .init(contract: contract, externalId: externalId) }
}

extension Intercom.Path.Contacts.External {
    public func get(includeMergeHistory: Bool? = nil, escapeIdentity: Bool? = nil) async throws(Intercom.Failure) -> IntercomContracts1.Contacts.FindByExternalId.Reply.Get {
        try await self.contract.contacts.findByExternalId.get(
            externalId: self.externalId,
            IntercomContracts1.Contacts.FindByExternalId.Request.GetQuery(includeMergeHistory: includeMergeHistory, escapeIdentity: escapeIdentity)
        )
    }
}
