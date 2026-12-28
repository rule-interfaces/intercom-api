public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Companies {
    public struct Search: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Companies {
    public var search: Intercom.Path.Companies.Search { .init(contract: contract) }
}

extension Intercom.Path.Companies.Search {
    public func create(
        query: IntercomContracts1.Companies.Search.Request.Create.Query,
        pagination: Intercom.StartingAfterPaging? = nil,
        sort: IntercomContracts1.Companies.Search.Request.Create.Sort? = nil
    ) async throws(Intercom.Failure) -> Intercom.CompanySearchResponse {
        try await self.contract.companies.search.create(IntercomContracts1.Companies.Search.Request.Create(query: query, pagination: pagination, sort: sort))
    }
}
