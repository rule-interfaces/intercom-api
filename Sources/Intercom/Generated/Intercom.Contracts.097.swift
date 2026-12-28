public import Intercom_Types

extension Intercom.Path {
    public struct CustomObjectInstances: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var customObjectInstances: Intercom.Path.CustomObjectInstances { .init(contract: contract) }
}
