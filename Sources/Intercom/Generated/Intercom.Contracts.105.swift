public import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Events {
    public struct Summaries: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Events {
    public var summaries: Intercom.Path.Events.Summaries { .init(contract: contract) }
}

extension Intercom.Path.Events.Summaries {
    public func create(
        eventSummaries: [IntercomContracts2.Events.Summaries.Request.Create.EventSummaries],
        userId: String? = nil,
        id: String? = nil,
        email: String? = nil
    ) async throws(Intercom.Failure) {
        try await self.contract.events.summaries.create(IntercomContracts2.Events.Summaries.Request.Create(eventSummaries: eventSummaries, userId: userId, id: id, email: email))
    }
}
