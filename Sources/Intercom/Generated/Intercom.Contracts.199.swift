public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct CustomObjectInstance: Sendable {
        package let contract: IntercomContracts.API
        package let customObjectTypeIdentifier: String
        package let customObjectInstanceId: String
    }
}

extension Intercom.Path {
    public func customObjectInstance(_ customObjectTypeIdentifier: String, _ customObjectInstanceId: String) -> Intercom.Path.CustomObjectInstance {
        .init(contract: contract, customObjectTypeIdentifier: customObjectTypeIdentifier, customObjectInstanceId: customObjectInstanceId)
    }
}

extension Intercom.Path.CustomObjectInstance {
    public func get() async throws(Intercom.Failure) -> IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierCustomObjectInstanceId {
        try await self.contract.customObjectInstances.get(customObjectTypeIdentifier: self.customObjectTypeIdentifier, customObjectInstanceId: self.customObjectInstanceId)
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.CustomObjectInstanceDeleted {
        try await self.contract.customObjectInstances.delete(customObjectTypeIdentifier: self.customObjectTypeIdentifier, customObjectInstanceId: self.customObjectInstanceId)
    }
}
