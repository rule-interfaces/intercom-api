public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact {
    public struct Companies: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
    }
}

extension Intercom.Path.Contact {
    public var companies: Intercom.Path.Contact.Companies { .init(contract: contract, contactId: contactId) }
}

extension Intercom.Path.Contact.Companies {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: IntercomContracts1.Contacts.Companies.Request.ListQuery.Order? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContactAttachedCompanies {
        try await self.contract.contacts.companies.list(contactId: self.contactId, IntercomContracts1.Contacts.Companies.Request.ListQuery(page: page, perPage: perPage, order: order))
    }

    public func create(id: String) async throws(Intercom.Failure) -> Intercom.Company {
        try await self.contract.contacts.companies.create(contactId: self.contactId, IntercomContracts1.Contacts.Companies.Request.Create(id: id))
    }
}
