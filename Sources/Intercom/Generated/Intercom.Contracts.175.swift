import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact.Companies {
    public struct Item: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
        package let companyId: String
    }
}

extension Intercom.Path.Contact.Companies {
    public func callAsFunction(_ companyId: String) -> Intercom.Path.Contact.Companies.Item { .init(contract: contract, contactId: contactId, companyId: companyId) }
}

extension Intercom.Path.Contact.Companies.Item {
    public func delete() async throws(Intercom.Failure) -> Intercom.Company { try await self.contract.contacts.companies.delete(contactId: self.contactId, companyId: self.companyId) }
}
