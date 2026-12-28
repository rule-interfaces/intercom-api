public import Intercom_Types

extension Intercom.Path {
    public struct Procedures: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var procedures: Intercom.Path.Procedures { .init(contract: contract) }
}
