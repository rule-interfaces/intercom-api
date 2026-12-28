public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Visitors {
    public struct Convert: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Visitors {
    public var convert: Intercom.Path.Visitors.Convert { .init(contract: contract) }
}

extension Intercom.Path.Visitors.Convert {
    public func create(
        type: String,
        visitor: IntercomContracts2.Visitors.Convert.Request.Create.Visitor,
        user: IntercomContracts2.Visitors.Convert.Request.Create.User? = nil
    ) async throws(Intercom.Failure) -> Intercom.Contact {
        try await self.contract.visitors.convert.create(IntercomContracts2.Visitors.Convert.Request.Create(type: type, visitor: visitor, user: user))
    }
}
