import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Export.Cancel {
    public struct Item: Sendable {
        package let contract: IntercomContracts.API
        package let jobIdentifier: String
    }
}

extension Intercom.Path.Export.Cancel {
    public func callAsFunction(_ jobIdentifier: String) -> Intercom.Path.Export.Cancel.Item { .init(contract: contract, jobIdentifier: jobIdentifier) }
}

extension Intercom.Path.Export.Cancel.Item {
    public func create() async throws(Intercom.Failure) -> Intercom.DataExport { try await self.contract.export.cancel.create(jobIdentifier: self.jobIdentifier) }
}
