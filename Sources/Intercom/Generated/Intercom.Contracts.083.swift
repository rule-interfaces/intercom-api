public import Intercom_Contracts_2
public import Intercom_Types
public import Intercom_Types_1

extension Intercom.Path.Content {
    public struct BulkActions: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Content {
    public var bulkActions: Intercom.Path.Content.BulkActions { .init(contract: contract) }
}

extension Intercom.Path.Content.BulkActions {
    public func create(
        action: IntercomContracts2.Content.BulkActions.Request.Create.Action,
        contentIds: [IntercomContracts2.Content.BulkActions.Request.Create.ContentIds],
        availability: IntercomContracts2.Content.BulkActions.Request.Create.Availability? = nil,
        audience: IntercomContracts2.Content.BulkActions.Request.Create.Audience? = nil,
        tags: IntercomContracts2.Content.BulkActions.Request.Create.Tags? = nil
    ) async throws(Intercom.Failure) -> Intercom.ContentBulkActionResponse {
        try await self.contract.content.bulkActions.create(
            IntercomContracts2.Content.BulkActions.Request.Create(action: action, contentIds: contentIds, availability: availability, audience: audience, tags: tags)
        )
    }
}
