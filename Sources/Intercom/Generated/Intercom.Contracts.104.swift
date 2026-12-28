public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path {
    public struct Events: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path {
    public var events: Intercom.Path.Events { .init(contract: contract) }
}

extension Intercom.Path.Events {
    public func get(
        filter: IntercomContracts2.Events.Request.GetQuery.Filter,
        type: IntercomContracts2.Events.Request.GetQuery.TypeValue,
        perPage: Int64? = nil,
        since: Int64? = nil,
        before: Int64? = nil,
        summary: Bool? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts2.Events.Reply.Get {
        try await self.contract.events.get(IntercomContracts2.Events.Request.GetQuery(filter: filter, type: type, perPage: perPage, since: since, before: before, summary: summary))
    }

    public func create(
        eventName: String? = nil,
        createdAt: Int64? = nil,
        userId: String? = nil,
        id: String? = nil,
        email: String? = nil,
        metadata: [String: IntercomContracts2.Events.Request.Create.Metadata]? = nil
    ) async throws(Intercom.Failure) {
        try await self.contract.events.create(IntercomContracts2.Events.Request.Create(eventName: eventName, createdAt: createdAt, userId: userId, id: id, email: email, metadata: metadata))
    }
}
