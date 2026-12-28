import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct DynamicContent: Sendable {
        package let contract: IntercomContracts.API
        package let id: String
    }
}

extension Intercom.Path {
    public func dynamicContent(_ id: String) -> Intercom.Path.DynamicContent { .init(contract: contract, id: id) }
}

extension Intercom.Path.DynamicContent {
    public func get() async throws(Intercom.Failure) -> Intercom.DynamicContent { try await self.contract.dynamicContents.get(id: self.id) }

    public func update(name: String? = nil, defaultLocale: String? = nil, variations: [Intercom.DynamicContentVariationRequest]? = nil) async throws(Intercom.Failure) -> Intercom.DynamicContent {
        try await self.contract.dynamicContents.update(id: self.id, IntercomContracts2.DynamicContents.Request.Update(name: name, defaultLocale: defaultLocale, variations: variations))
    }

    public func delete() async throws(Intercom.Failure) { try await self.contract.dynamicContents.delete(id: self.id) }
}
