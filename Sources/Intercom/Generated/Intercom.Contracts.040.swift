public import Intercom_Types

extension Intercom.Path.Download.Content {
    public struct Data: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Download.Content {
    public var data: Intercom.Path.Download.Content.Data { .init(contract: contract) }
}
