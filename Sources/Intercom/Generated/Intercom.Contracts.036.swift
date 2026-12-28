import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Export {
    public struct Workflow: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path.Export {
    public func workflow(_ id: String) -> Intercom.Path.Export.Workflow { .init(contract: contract, id: id) }
}

extension Intercom.Path.Export.Workflow {
    public func get() async throws(Intercom.Failure) -> Intercom.WorkflowExport { try await self.contract.export.workflows.get(id: self.id) }
}
