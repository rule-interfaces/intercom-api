public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct DynamicContents: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var dynamicContents: Intercom.Path.DynamicContents { .init(contract: contract) }
}

extension Intercom.Path.DynamicContents {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Intercom.Failure) -> Intercom.DynamicContentList {
        try await self.contract.dynamicContents.list(IntercomContracts2.DynamicContents.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        name: String,
        contentType: IntercomContracts2.DynamicContents.Request.Create.ContentType,
        defaultLocale: String,
        variations: [Intercom.DynamicContentVariationRequest]
    ) async throws(Intercom.Failure) -> Intercom.DynamicContent {
        try await self.contract.dynamicContents.create(IntercomContracts2.DynamicContents.Request.Create(name: name, contentType: contentType, defaultLocale: defaultLocale, variations: variations))
    }
}
