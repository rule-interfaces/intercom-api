import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.HelpCenter {
    public struct Collections: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.HelpCenter {
    public var collections: Intercom.Path.HelpCenter.Collections { .init(contract: contract) }
}

extension Intercom.Path.HelpCenter.Collections {
    public func list(page: Int64? = nil, perPage: Int64? = nil, helpCenterId: Int64? = nil) async throws(Intercom.Failure) -> Intercom.CollectionList {
        try await self.contract.helpCenter.collections.list(IntercomContracts1.HelpCenter.Collections.Request.ListQuery(page: page, perPage: perPage, helpCenterId: helpCenterId))
    }

    public func create(
        name: String? = nil,
        description: String? = nil,
        icon: String? = nil,
        translatedContent: Intercom.GroupTranslatedContent? = nil,
        parentId: String? = nil,
        helpCenterId: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.Collection {
        try await self.contract.helpCenter.collections.create(
            IntercomContracts1.HelpCenter.Collections.Request.Create(
                name: name,
                description: description,
                icon: icon,
                translatedContent: translatedContent,
                parentId: parentId,
                helpCenterId: helpCenterId
            )
        )
    }
}
