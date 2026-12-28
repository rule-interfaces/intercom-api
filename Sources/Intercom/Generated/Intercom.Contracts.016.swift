import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai {
    public struct ApiTemplateSource: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path.Ai {
    public func apiTemplateSource(_ id: String) -> Intercom.Path.Ai.ApiTemplateSource { .init(contract: contract, id: id) }
}

extension Intercom.Path.Ai.ApiTemplateSource {
    public func get() async throws(Intercom.Failure) -> Intercom.ApiTemplateSource { try await self.contract.ai.apiTemplateSources.get(id: self.id) }

    public func update(template: Intercom.ApiTemplate? = nil, authToken: String? = nil) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource {
        try await self.contract.ai.apiTemplateSources.update(id: self.id, IntercomContracts1.Ai.ApiTemplateSources.Request.Update(template: template, authToken: authToken))
    }

    public func sync() async throws(Intercom.Failure) -> Intercom.ApiTemplateSource { try await self.contract.ai.apiTemplateSources.sync(id: self.id) }
}
