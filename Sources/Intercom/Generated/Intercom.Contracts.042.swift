public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Download {
    public struct ReportingDataStep: Sendable {
        package let contract: IntercomContracts.API
        package let jobIdentifier: String
    }
}

extension Intercom.Path.Download {
    public func reportingData(_ jobIdentifier: String) -> Intercom.Path.Download.ReportingDataStep { .init(contract: contract, jobIdentifier: jobIdentifier) }
}

extension Intercom.Path.Download.ReportingDataStep {
    public func get() async throws(Intercom.Failure) -> [Byte] { try await self.contract.download.reportingData.get(jobIdentifier: self.jobIdentifier).body }

    public func getReply() async throws(Intercom.Failure) -> HTTP.Reply.Message<IntercomContracts1.Download.ReportingData.Reply.GetHeaders, [Byte]> {
        try await self.contract.download.reportingData.get(jobIdentifier: self.jobIdentifier)
    }
}
