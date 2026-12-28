import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Company {
    public struct Contacts: Sendable {
        package let contract: IntercomContracts.API
        package let companyId: String
    }
}

extension Intercom.Path.Company {
    public var contacts: Intercom.Path.Company.Contacts { .init(contract: contract, companyId: companyId) }
}

extension Intercom.Path.Company.Contacts {
    public func list(perPage: Int64? = nil, startingAfter: String? = nil, includeMergeHistory: String? = nil) async throws(Intercom.Failure) -> Intercom.CompanyAttachedContacts {
        try await self.contract.companies.contacts.list(
            companyId: self.companyId,
            IntercomContracts1.Companies.Contacts.Request.ListQuery(perPage: perPage, startingAfter: startingAfter, includeMergeHistory: includeMergeHistory)
        )
    }
}
