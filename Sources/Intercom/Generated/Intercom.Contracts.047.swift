public import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Fin {
    public struct Capabilities: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var capabilities: Intercom.Path.Fin.Capabilities { .init(contract: contract) }
}

extension Intercom.Path.Fin.Capabilities {
    public func create(user: Intercom.FinAgentUser) async throws(Intercom.Failure) -> IntercomContracts1.Fin.Capabilities.Reply.Create {
        try await self.contract.fin.capabilities.create(IntercomContracts1.Fin.Capabilities.Request.Create(user: user))
    }
}
