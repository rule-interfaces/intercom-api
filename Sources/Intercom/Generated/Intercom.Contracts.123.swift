import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct SubscriptionTypes: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var subscriptionTypes: Intercom.Path.SubscriptionTypes { .init(contract: contract) }
}

extension Intercom.Path.SubscriptionTypes {
    public func get() async throws(Intercom.Failure) -> Intercom.SubscriptionTypeList { try await self.contract.subscriptionTypes.get() }
}
