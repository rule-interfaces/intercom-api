public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct DataConnector: Sendable {
        package let contract: IntercomContracts.API
        package let dataConnectorId: String
    }
}

extension Intercom.Path {
    public func dataConnector(_ dataConnectorId: String) -> Intercom.Path.DataConnector { .init(contract: contract, dataConnectorId: dataConnectorId) }
}

extension Intercom.Path.DataConnector {
    public func get(stateVersion: IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery.StateVersion? = nil) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail {
        try await self.contract.dataConnectors.get(dataConnectorId: self.dataConnectorId, IntercomContracts2.DataConnectors.Request.GetDataConnectorIdQuery(stateVersion: stateVersion))
    }

    public func update(
        name: String? = nil,
        description: String? = nil,
        internalDescription: String? = nil,
        state: IntercomContracts2.DataConnectors.Request.Update.State? = nil,
        httpMethod: IntercomContracts2.DataConnectors.Request.Update.HttpMethod? = nil,
        url: String? = nil,
        body: String? = nil,
        directFinUsage: Bool? = nil,
        audiences: [IntercomContracts2.DataConnectors.Request.Update.Audiences]? = nil,
        headers: [IntercomContracts2.DataConnectors.Request.Update.Headers]? = nil,
        dataInputs: [IntercomContracts2.DataConnectors.Request.Update.DataInputs]? = nil,
        customerAuthentication: Bool? = nil,
        bypassAuthentication: Bool? = nil,
        enforceAuth: Bool? = nil,
        validateMissingAttributes: Bool? = nil,
        mockResponse: JSON? = nil,
        tokenIds: [String]? = nil
    ) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail {
        try await self.contract.dataConnectors.update(
            dataConnectorId: self.dataConnectorId,
            IntercomContracts2.DataConnectors.Request.Update(
                name: name,
                description: description,
                internalDescription: internalDescription,
                state: state,
                httpMethod: httpMethod,
                url: url,
                body: body,
                directFinUsage: directFinUsage,
                audiences: audiences,
                headers: headers,
                dataInputs: dataInputs,
                customerAuthentication: customerAuthentication,
                bypassAuthentication: bypassAuthentication,
                enforceAuth: enforceAuth,
                validateMissingAttributes: validateMissingAttributes,
                mockResponse: mockResponse,
                tokenIds: tokenIds
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedDataConnectorObject { try await self.contract.dataConnectors.delete(dataConnectorId: self.dataConnectorId) }
}
