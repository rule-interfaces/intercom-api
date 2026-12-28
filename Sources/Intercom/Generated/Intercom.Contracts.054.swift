import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.HelpCenter {
    public struct HelpCenters: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.HelpCenter {
    public var helpCenters: Intercom.Path.HelpCenter.HelpCenters { .init(contract: contract) }
}

extension Intercom.Path.HelpCenter.HelpCenters {
    public func get() async throws(Intercom.Failure) -> Intercom.HelpCenterList { try await self.contract.helpCenter.helpCenters.get() }
}
