public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Contact {
    public struct GrantedCompanies: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var grantedCompanies: Intercom.Path.Contact.GrantedCompanies { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.GrantedCompanies {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery.Order? = nil
    ) async throws(Intercom.Failure) -> Intercom.GrantedCompanyList {
        try await self.contract.contacts.grantedCompanies.list(contactId: self.contactId, IntercomContracts1.Contacts.GrantedCompanies.Request.ListQuery(page: page, perPage: perPage, order: order))
    }

    public func replace(companyIds: [String]) async throws(Intercom.Failure) -> Intercom.GrantedCompanyList {
        try await self.contract.contacts.grantedCompanies.replace(contactId: self.contactId, IntercomContracts1.Contacts.GrantedCompanies.Request.Replace(companyIds: companyIds))
    }
}
