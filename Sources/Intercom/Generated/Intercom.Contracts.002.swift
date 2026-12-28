public import Intercom_Types

extension Intercom {
    public struct Path: Sendable {
        package let contract: IntercomContracts.API

        public init(_ api: IntercomContracts.API) { contract = api }
    }
}
