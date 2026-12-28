import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct SubscriptionType: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func subscriptionType(_ id: String) -> Intercom.Path.SubscriptionType { .init(contract: contract, id: id) }
}

extension Intercom.Path.SubscriptionType {
    public func get() async throws(Intercom.Failure) -> Intercom.SubscriptionType { try await self.contract.subscriptionTypes.get(id: self.id) }
}
