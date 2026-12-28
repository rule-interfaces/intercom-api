public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Export.ReportingData {
    public struct Enqueue: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Export.ReportingData {
    public var enqueue: Intercom.Path.Export.ReportingData.Enqueue { .init(contract: contract) }
}

extension Intercom.Path.Export.ReportingData.Enqueue {
    public func create(datasetId: String, attributeIds: [String], startTime: Int64, endTime: Int64) async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.Enqueue.Reply.Create {
        try await self.contract.export.reportingData.enqueue.create(
            IntercomContracts1.Export.ReportingData.Enqueue.Request.Create(datasetId: datasetId, attributeIds: attributeIds, startTime: startTime, endTime: endTime)
        )
    }
}
