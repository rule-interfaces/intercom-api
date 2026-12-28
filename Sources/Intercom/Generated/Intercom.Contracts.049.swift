public import Intercom_Types

extension Intercom.Path.Fin {
    public struct Procedures: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Fin {
    public var procedures: Intercom.Path.Fin.Procedures { .init(contract: contract) }
}
