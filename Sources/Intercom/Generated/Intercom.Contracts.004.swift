import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct Macros: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var macros: Intercom.Path.Macros { .init(contract: contract) }
}

extension Intercom.Path.Macros {
    public func get(perPage: Int64? = nil, startingAfter: String? = nil, updatedSince: Int64? = nil) async throws(Intercom.Failure) -> Intercom.MacroList {
        try await self.contract.macros.get(IntercomContracts1.Macros.Request.GetQuery(perPage: perPage, startingAfter: startingAfter, updatedSince: updatedSince))
    }
}
