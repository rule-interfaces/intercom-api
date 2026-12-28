import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Calls: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var calls: Intercom.Path.Calls { .init(contract: contract) }
}

extension Intercom.Path.Calls {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.CallList {
        try await self.contract.calls.list(IntercomContracts2.Calls.Request.ListQuery(page: page, perPage: perPage))
    }
}
