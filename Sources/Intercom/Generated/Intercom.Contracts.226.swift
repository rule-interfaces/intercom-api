import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct Brand: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func brand(_ id: String) -> Intercom.Path.Brand { .init(contract: contract, id: id) }
}

extension Intercom.Path.Brand {
    public func get() async throws(Intercom.Failure) -> Intercom.Brand { try await self.contract.brands.get(id: self.id) }
}
