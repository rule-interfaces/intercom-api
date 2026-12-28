public import Intercom_Types

extension Intercom.Path {
    public struct Download: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var download: Intercom.Path.Download { .init(contract: contract) }
}
