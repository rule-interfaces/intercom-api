import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Ai {
    public struct ApiTemplateSources: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Ai {
    public var apiTemplateSources: Intercom.Path.Ai.ApiTemplateSources { .init(contract: contract) }
}

extension Intercom.Path.Ai.ApiTemplateSources {
    public func create(template: Intercom.ApiTemplate, authToken: String) async throws(Intercom.Failure) -> Intercom.ApiTemplateSource {
        try await self.contract.ai.apiTemplateSources.create(IntercomContracts1.Ai.ApiTemplateSources.Request.Create(template: template, authToken: authToken))
    }
}
