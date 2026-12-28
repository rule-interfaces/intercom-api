public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Export.ReportingData {
    public struct Item: Sendable {
        package let contract: IntercomContracts.API
        package let jobIdentifier: String
    }
}

extension Intercom.Path.Export.ReportingData {
    public func callAsFunction(_ jobIdentifier: String) -> Intercom.Path.Export.ReportingData.Item { .init(contract: contract, jobIdentifier: jobIdentifier) }
}

extension Intercom.Path.Export.ReportingData.Item {
    public func get() async throws(Intercom.Failure) -> IntercomContracts1.Export.ReportingData.Reply.Get { try await self.contract.export.reportingData.get(jobIdentifier: self.jobIdentifier) }
}
