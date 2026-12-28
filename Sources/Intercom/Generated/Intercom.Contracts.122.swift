import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct SlaRules: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var slaRules: Intercom.Path.SlaRules { .init(contract: contract) }
}

extension Intercom.Path.SlaRules {
    public func get() async throws(Intercom.Failure) -> Intercom.SlaRuleList { try await self.contract.slaRules.get() }
}
