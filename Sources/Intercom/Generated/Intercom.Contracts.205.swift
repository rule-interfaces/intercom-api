import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.DataConnector {
    public struct ExecutionResult: Sendable {
        package let contract: IntercomContracts.API
        package let dataConnectorId: String
        package let id: String
    }
}

extension Intercom.Path.DataConnector {
    public func executionResult(_ id: String) -> Intercom.Path.DataConnector.ExecutionResult { .init(contract: contract, dataConnectorId: dataConnectorId, id: id) }
}

extension Intercom.Path.DataConnector.ExecutionResult {
    public func get() async throws(Intercom.Failure) -> Intercom.DataConnectorExecutionResult {
        try await self.contract.dataConnectors.executionResults.get(dataConnectorId: self.dataConnectorId, id: self.id)
    }
}
