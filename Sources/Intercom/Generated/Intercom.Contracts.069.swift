public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Companies.Bulk {
    public struct Delete: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Companies.Bulk {
    public var delete: Intercom.Path.Companies.Bulk.Delete { .init(contract: contract) }
}

extension Intercom.Path.Companies.Bulk.Delete {
    public func create(
        companies: [IntercomContracts1.Companies.Bulk.Delete.Request.Create.Companies],
        job: IntercomContracts1.Companies.Bulk.Delete.Request.Create.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob {
        try await self.contract.companies.bulk.delete.create(IntercomContracts1.Companies.Bulk.Delete.Request.Create(companies: companies, job: job))
    }
}
