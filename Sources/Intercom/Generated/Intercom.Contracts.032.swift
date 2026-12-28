import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Export.Content {
    public struct DataStep: Sendable {
        package let contract: IntercomContracts.API
        package let jobIdentifier: String
    }
}

extension Intercom.Path.Export.Content {
    public func data(_ jobIdentifier: String) -> Intercom.Path.Export.Content.DataStep { .init(contract: contract, jobIdentifier: jobIdentifier) }
}

extension Intercom.Path.Export.Content.DataStep {
    public func get() async throws(Intercom.Failure) -> Intercom.DataExport { try await self.contract.export.content.data.get(jobIdentifier: self.jobIdentifier) }
}
