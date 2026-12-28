public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Companies {
    public struct List: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Companies {
    public var list: Intercom.Path.Companies.List { .init(contract: contract) }
}

extension Intercom.Path.Companies.List {
    public func create(page: Int64? = nil, perPage: Int64? = nil, order: IntercomContracts1.Companies.List.Request.CreateQuery.Order? = nil) async throws(Intercom.Failure) -> Intercom.CompanyList {
        try await self.contract.companies.list.create(IntercomContracts1.Companies.List.Request.CreateQuery(page: page, perPage: perPage, order: order))
    }
}
