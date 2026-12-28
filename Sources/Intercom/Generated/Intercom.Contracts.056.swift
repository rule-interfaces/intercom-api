import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.HelpCenter {
    public struct HelpCenter: Sendable {
        package let contract: IntercomContracts.API
        package let helpCenterId: String
    }
}

extension Intercom.Path.HelpCenter {
    public func helpCenter(_ helpCenterId: String) -> Intercom.Path.HelpCenter.HelpCenter { .init(contract: contract, helpCenterId: helpCenterId) }
}

extension Intercom.Path.HelpCenter.HelpCenter {
    public func get() async throws(Intercom.Failure) -> Intercom.HelpCenter { try await self.contract.helpCenter.helpCenters.get(helpCenterId: self.helpCenterId) }
}
