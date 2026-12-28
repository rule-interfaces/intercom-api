import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path {
    public struct AwayStatusReasons: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var awayStatusReasons: Intercom.Path.AwayStatusReasons { .init(contract: contract) }
}

extension Intercom.Path.AwayStatusReasons {
    public func get() async throws(Intercom.Failure) -> Intercom.AwayStatusReasonList { try await self.contract.awayStatusReasons.get() }
}
