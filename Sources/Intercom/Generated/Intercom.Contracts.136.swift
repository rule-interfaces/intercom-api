import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Brands: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var brands: Intercom.Path.Brands { .init(contract: contract) }
}

extension Intercom.Path.Brands {
    public func get() async throws(Intercom.Failure) -> Intercom.BrandList { try await self.contract.brands.get() }
}
