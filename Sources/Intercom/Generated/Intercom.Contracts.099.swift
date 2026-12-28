public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct AuthTokens: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var authTokens: Intercom.Path.AuthTokens { .init(contract: contract) }
}

extension Intercom.Path.AuthTokens {
    public func get(perPage: Int64? = nil, startingAfter: String? = nil) async throws(Intercom.Failure) -> Intercom.AuthTokenList {
        try await self.contract.authTokens.get(IntercomContracts2.AuthTokens.Request.GetQuery(perPage: perPage, startingAfter: startingAfter))
    }

    public func create(
        name: String,
        tokenType: IntercomContracts2.AuthTokens.Request.Create.TokenType? = nil,
        tokenValue: String? = nil,
        requestHeaderKey: String? = nil,
        tokenPrefix: String? = nil,
        description: String? = nil,
        oauthConfiguration: Intercom.OauthConfiguration? = nil
    ) async throws(Intercom.Failure) -> Intercom.AuthToken {
        try await self.contract.authTokens.create(
            IntercomContracts2.AuthTokens.Request.Create(
                name: name,
                tokenType: tokenType,
                tokenValue: tokenValue,
                requestHeaderKey: requestHeaderKey,
                tokenPrefix: tokenPrefix,
                description: description,
                oauthConfiguration: oauthConfiguration
            )
        )
    }
}
