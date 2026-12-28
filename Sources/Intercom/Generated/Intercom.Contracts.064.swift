public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Companies: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var companies: Intercom.Path.Companies { .init(contract: contract) }
}

extension Intercom.Path.Companies {
    public func get(
        name: String? = nil,
        companyId: String? = nil,
        tagId: String? = nil,
        segmentId: String? = nil,
        type: IntercomContracts1.Companies.Request.GetQuery.TypeValue? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Companies.Reply.GetQuery {
        try await self.contract.companies.get(
            IntercomContracts1.Companies.Request.GetQuery(name: name, companyId: companyId, tagId: tagId, segmentId: segmentId, type: type, page: page, perPage: perPage)
        )
    }

    public func create(
        name: String? = nil,
        companyId: String? = nil,
        id: String? = nil,
        plan: String? = nil,
        size: Int64? = nil,
        website: String? = nil,
        industry: String? = nil,
        customAttributes: [String: IntercomContracts1.Companies.Request.Create.CustomAttributes]? = nil,
        remoteCreatedAt: Int64? = nil,
        updateLastRequestAt: Bool? = nil,
        monthlySpend: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.Company {
        try await self.contract.companies.create(
            IntercomContracts1.Companies.Request.Create(
                name: name,
                companyId: companyId,
                id: id,
                plan: plan,
                size: size,
                website: website,
                industry: industry,
                customAttributes: customAttributes,
                remoteCreatedAt: remoteCreatedAt,
                updateLastRequestAt: updateLastRequestAt,
                monthlySpend: monthlySpend
            )
        )
    }
}
