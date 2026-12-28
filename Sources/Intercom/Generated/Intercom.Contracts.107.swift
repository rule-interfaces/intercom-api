public import Intercom_Types

extension Intercom.Path.Jobs {
    public struct Status: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Jobs {
    public var status: Intercom.Path.Jobs.Status { .init(contract: contract) }
}
