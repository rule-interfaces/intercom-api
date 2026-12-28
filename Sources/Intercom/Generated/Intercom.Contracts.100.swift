public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1
public import JSON

extension Intercom.Path {
    public struct DataConnectors: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var dataConnectors: Intercom.Path.DataConnectors { .init(contract: contract) }
}

extension Intercom.Path.DataConnectors {
    public func get(perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.DataConnectorList {
        try await self.contract.dataConnectors.get(IntercomContracts2.DataConnectors.Request.GetQuery(perPage: perPage, startingAfter: startingAfter))
    }

    public func create(
        name: String,
        description: String? = nil,
        internalDescription: String? = nil,
        httpMethod: IntercomContracts2.DataConnectors.Request.Create.HttpMethod? = nil,
        url: String? = nil,
        body: String? = nil,
        directFinUsage: Bool? = nil,
        audiences: [IntercomContracts2.DataConnectors.Request.Create.Audiences]? = nil,
        headers: [IntercomContracts2.DataConnectors.Request.Create.Headers]? = nil,
        dataInputs: [IntercomContracts2.DataConnectors.Request.Create.DataInputs]? = nil,
        customerAuthentication: Bool? = nil,
        bypassAuthentication: Bool? = nil,
        enforceAuth: Bool? = nil,
        validateMissingAttributes: Bool? = nil,
        mockResponse: JSON? = nil,
        tokenIds: [String]? = nil
    ) async throws(Intercom.Failure) -> Intercom.DataConnectorDetail {
        try await self.contract.dataConnectors.create(
            IntercomContracts2.DataConnectors.Request.Create(
                name: name,
                description: description,
                internalDescription: internalDescription,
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
}
