public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.DataConnector {
    public struct ExecutionResults: Sendable {
        package let contract: IntercomContracts.API
        package let dataConnectorId: String
    }
}

extension Intercom.Path.DataConnector {
    public var executionResults: Intercom.Path.DataConnector.ExecutionResults { .init(contract: contract, dataConnectorId: dataConnectorId) }
}

extension Intercom.Path.DataConnector.ExecutionResults {
    public func get(
        perPage: Int64? = nil,
        startingAfter: String? = nil,
        success: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.Success? = nil,
        errorType: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.ErrorType? = nil,
        startTs: Int64? = nil,
        endTs: Int64? = nil,
        includeBodies: IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery.IncludeBodies? = nil
    ) async throws(Intercom.Failure) -> Intercom.DataConnectorExecutionResultList {
        try await self.contract.dataConnectors.executionResults.get(
            dataConnectorId: self.dataConnectorId,
            IntercomContracts2.DataConnectors.ExecutionResults.Request.GetDataConnectorIdQuery(
                perPage: perPage,
                startingAfter: startingAfter,
                success: success,
                errorType: errorType,
                startTs: startTs,
                endTs: endTs,
                includeBodies: includeBodies
            )
        )
    }
}
