import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Company {
    public struct Segments: Sendable {
        package let contract: IntercomContracts.API
        package let companyId: String
    }
}

extension Intercom.Path.Company {
    public var segments: Intercom.Path.Company.Segments { .init(contract: contract, companyId: companyId) }
}

extension Intercom.Path.Company.Segments {
    public func get() async throws(Intercom.Failure) -> Intercom.CompanyAttachedSegments { try await self.contract.companies.segments.get(companyId: self.companyId) }
}
