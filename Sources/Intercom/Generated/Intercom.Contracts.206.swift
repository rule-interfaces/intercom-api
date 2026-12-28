import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.DataConnector {
    public struct Version: Sendable {
        package let contract: IntercomContracts.API
        package let dataConnectorId: String
        package let versionId: Int64
    }
}

extension Intercom.Path.DataConnector {
    public func version(_ versionId: Int64) -> Intercom.Path.DataConnector.Version { .init(contract: contract, dataConnectorId: dataConnectorId, versionId: versionId) }
}

extension Intercom.Path.DataConnector.Version {
    public func get() async throws(Intercom.Failure) -> Intercom.DataConnectorVersion {
        try await self.contract.dataConnectors.versions.get(dataConnectorId: self.dataConnectorId, versionId: self.versionId)
    }

    public func update(note: String? = nil) async throws(Intercom.Failure) -> Intercom.DataConnectorVersion {
        try await self.contract.dataConnectors.versions.update(dataConnectorId: self.dataConnectorId, versionId: self.versionId, IntercomContracts2.DataConnectors.Versions.Request.Update(note: note))
    }
}
