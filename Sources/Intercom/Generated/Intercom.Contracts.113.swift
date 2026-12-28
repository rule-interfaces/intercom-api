public import Intercom_Types

extension Intercom.Path {
    public struct News: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var news: Intercom.Path.News { .init(contract: contract) }
}
