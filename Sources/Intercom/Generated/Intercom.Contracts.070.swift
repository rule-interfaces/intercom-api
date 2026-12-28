import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Companies {
    public struct BulkStep: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path.Companies {
    public func bulk(_ id: String) -> Intercom.Path.Companies.BulkStep { .init(contract: contract, id: id) }
}

extension Intercom.Path.Companies.BulkStep {
    public func get() async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob { try await self.contract.companies.bulk.get(id: self.id) }
}
