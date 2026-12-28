public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Company: Sendable {
        package let contract: IntercomContracts.API
        package let companyId: String
    }
}

extension Intercom.Path {
    public func company(_ companyId: String) -> Intercom.Path.Company { .init(contract: contract, companyId: companyId) }
}

extension Intercom.Path.Company {
    public func get(
        type: IntercomContracts1.Companies.Request.GetCompanyIdQuery.TypeValue? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Companies.Reply.GetCompanyId {
        try await self.contract.companies.get(companyId: self.companyId, IntercomContracts1.Companies.Request.GetCompanyIdQuery(type: type, page: page, perPage: perPage))
    }

    public func update(
        name: String? = nil,
        updateLastRequestAt: Bool? = nil,
        plan: String? = nil,
        size: Int64? = nil,
        website: String? = nil,
        industry: String? = nil,
        customAttributes: [String: IntercomContracts1.Companies.Request.Update.CustomAttributes]? = nil,
        remoteCreatedAt: Int64? = nil,
        monthlySpend: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.Company {
        try await self.contract.companies.update(
            companyId: self.companyId,
            IntercomContracts1.Companies.Request.Update(
                name: name,
                updateLastRequestAt: updateLastRequestAt,
                plan: plan,
                size: size,
                website: website,
                industry: industry,
                customAttributes: customAttributes,
                remoteCreatedAt: remoteCreatedAt,
                monthlySpend: monthlySpend
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedCompanyObject { try await self.contract.companies.delete(companyId: self.companyId) }
}
