public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Companies {
    public struct Bulk: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Companies {
    public var bulk: Intercom.Path.Companies.Bulk { .init(contract: contract) }
}

extension Intercom.Path.Companies.Bulk {
    public func create(
        companies: [IntercomContracts1.Companies.Bulk.Request.Create.Companies],
        job: IntercomContracts1.Companies.Bulk.Request.Create.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob {
        try await self.contract.companies.bulk.create(IntercomContracts1.Companies.Bulk.Request.Create(companies: companies, job: job))
    }

    public func update(
        companies: [IntercomContracts1.Companies.Bulk.Request.Update.Companies],
        job: IntercomContracts1.Companies.Bulk.Request.Update.Job? = nil
    ) async throws(Intercom.Failure) -> Intercom.CompaniesBulkJob {
        try await self.contract.companies.bulk.update(IntercomContracts1.Companies.Bulk.Request.Update(companies: companies, job: job))
    }
}
