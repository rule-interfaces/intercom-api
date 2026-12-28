public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Export.ReportingData {
    public struct GetDatasets: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export.ReportingData {
    public var getDatasets: Intercom.Path.Export.ReportingData.GetDatasets { .init(contract: contract) }
}

extension Intercom.Path.Export.ReportingData.GetDatasets {
    public func get() async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.GetDatasets.Reply.Get { try await self.contract.export.reportingData.getDatasets.get() }
}
