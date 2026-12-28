import Intercom_Contracts_1
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.HelpCenter {
    public struct Collection: Sendable {
        package let contract: IntercomContracts.API
        package let collectionId: Int64
    }
}

extension Intercom.Path.HelpCenter {
    public func collection(_ collectionId: Int64) -> Intercom.Path.HelpCenter.Collection { .init(contract: contract, collectionId: collectionId) }
}

extension Intercom.Path.HelpCenter.Collection {
    public func get() async throws(Intercom.Failure) -> Intercom.Collection { try await self.contract.helpCenter.collections.get(collectionId: self.collectionId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        icon: String? = nil,
        translatedContent: Intercom.GroupTranslatedContent? = nil,
        parentId: String? = nil,
        helpCenterId: Int64? = nil
    ) async throws(Intercom.Failure) -> Intercom.Collection {
        try await self.contract.helpCenter.collections.update(
            collectionId: self.collectionId,
            IntercomContracts1.HelpCenter.Collections.Request.Update(
                name: name,
                description: description,
                icon: icon,
                translatedContent: translatedContent,
                parentId: parentId,
                helpCenterId: helpCenterId
            )
        )
    }

    public func delete() async throws(Intercom.Failure) -> Intercom.DeletedCollectionObject { try await self.contract.helpCenter.collections.delete(collectionId: self.collectionId) }
}
