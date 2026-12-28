public import Intercom_Types

extension Intercom.Path {
    public struct Jobs: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var jobs: Intercom.Path.Jobs { .init(contract: contract) }
}
