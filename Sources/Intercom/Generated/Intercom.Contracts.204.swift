import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.DataConnector {
    public struct Versions: Sendable {
        package let contract: IntercomContracts.API
        package let dataConnectorId: String
    }
}

extension Intercom.Path.DataConnector {
    public var versions: Intercom.Path.DataConnector.Versions { .init(contract: contract, dataConnectorId: dataConnectorId) }
}

extension Intercom.Path.DataConnector.Versions {
    public func get(perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.DataConnectorVersionList {
        try await self.contract.dataConnectors.versions.get(
            dataConnectorId: self.dataConnectorId,
            IntercomContracts2.DataConnectors.Versions.Request.GetDataConnectorIdQuery(perPage: perPage, startingAfter: startingAfter)
        )
    }
}
