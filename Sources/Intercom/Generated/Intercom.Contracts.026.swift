public import Intercom_Types

extension Intercom.Path.Export {
    public struct ReportingData: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export {
    public var reportingData: Intercom.Path.Export.ReportingData { .init(contract: contract) }
}
