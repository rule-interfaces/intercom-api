import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Contact.GrantedCompanies {
    public struct Item: Sendable {
        package let contract: IntercomContracts.API
        package let contactId: String
        package let companyId: String
    }
}

extension Intercom.Path.Contact.GrantedCompanies {
    public func callAsFunction(_ companyId: String) -> Intercom.Path.Contact.GrantedCompanies.Item { .init(contract: contract, contactId: contactId, companyId: companyId) }
}

extension Intercom.Path.Contact.GrantedCompanies.Item {
    public func delete() async throws(Intercom.Failure) { try await self.contract.contacts.grantedCompanies.delete(contactId: self.contactId, companyId: self.companyId) }
}
