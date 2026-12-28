import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Companies {
    public struct Scroll: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Companies {
    public var scroll: Intercom.Path.Companies.Scroll { .init(contract: contract) }
}

extension Intercom.Path.Companies.Scroll {
    public func list(scrollParam: String? = nil) async throws(Intercom.Failure) -> Intercom.CompanyScroll? {
        try await self.contract.companies.scroll.list(IntercomContracts1.Companies.Scroll.Request.ListQuery(scrollParam: scrollParam))
    }
}
