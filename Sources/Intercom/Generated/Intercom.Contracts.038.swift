public import Intercom_Types

extension Intercom.Path.Download {
    public struct ReportingData: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Download {
    public var reportingData: Intercom.Path.Download.ReportingData { .init(contract: contract) }
}
