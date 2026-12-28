import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct AuthToken: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func authToken(_ id: String) -> Intercom.Path.AuthToken { .init(contract: contract, id: id) }
}

extension Intercom.Path.AuthToken {
    public func get() async throws(Intercom.Failure) -> Intercom.AuthToken { try await self.contract.authTokens.get(id: self.id) }

    public func update(name: String? = nil, requestHeaderKey: String? = nil, tokenPrefix: String? = nil, description: String? = nil) async throws(Intercom.Failure) -> Intercom.AuthToken {
        try await self.contract.authTokens.update(
            id: self.id,
            IntercomContracts2.AuthTokens.Request.Update(name: name, requestHeaderKey: requestHeaderKey, tokenPrefix: tokenPrefix, description: description)
        )
    }
}
