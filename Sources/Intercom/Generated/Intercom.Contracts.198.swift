public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path {
    public struct CustomObjects: Sendable {
        package let contract: IntercomContracts.API
        package let customObjectTypeIdentifier: String
    }
}

extension Intercom.Path {
    public func customObjects(_ customObjectTypeIdentifier: String) -> Intercom.Path.CustomObjects { .init(contract: contract, customObjectTypeIdentifier: customObjectTypeIdentifier) }
}

extension Intercom.Path.CustomObjects {
    public func get(
        referencesContactId: String? = nil,
        referencesConversationId: String? = nil,
        externalId: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts2.CustomObjectInstances.Reply.GetCustomObjectTypeIdentifierQuery {
        try await self.contract.customObjectInstances.get(
            customObjectTypeIdentifier: self.customObjectTypeIdentifier,
            IntercomContracts2.CustomObjectInstances.Request.GetCustomObjectTypeIdentifierQuery(
                referencesContactId: referencesContactId,
                referencesConversationId: referencesConversationId,
                externalId: externalId,
                page: page,
                perPage: perPage
            )
        )
    }

    public func create(
        externalId: String? = nil,
        externalCreatedAt: Int64? = nil,
        externalUpdatedAt: Int64? = nil,
        customAttributes: [String: IntercomContracts2.CustomObjectInstances.Request.Create.CustomAttributes]? = nil
    ) async throws(Intercom.Failure) -> Intercom.CustomObjectInstance? {
        try await self.contract.customObjectInstances.create(
            customObjectTypeIdentifier: self.customObjectTypeIdentifier,
            IntercomContracts2.CustomObjectInstances.Request.Create(
                externalId: externalId,
                externalCreatedAt: externalCreatedAt,
                externalUpdatedAt: externalUpdatedAt,
                customAttributes: customAttributes
            )
        )
    }

    public func delete(externalId: String) async throws(Intercom.Failure) -> Intercom.CustomObjectInstanceDeleted {
        try await self.contract.customObjectInstances.delete(
            customObjectTypeIdentifier: self.customObjectTypeIdentifier,
            IntercomContracts2.CustomObjectInstances.Request.DeleteCustomObjectTypeIdentifierQuery(externalId: externalId)
        )
    }
}
