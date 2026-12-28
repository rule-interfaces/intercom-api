import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contacts {
    public struct BulkStep: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path.Contacts {
    public func bulk(_ id: String) -> Intercom.Path.Contacts.BulkStep { .init(contract: contract, id: id) }
}

extension Intercom.Path.Contacts.BulkStep {
    public func get() async throws(Intercom.Failure) -> Intercom.ContactsBulkJob { try await self.contract.contacts.bulk.get(id: self.id) }
}
