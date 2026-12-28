import Intercom_Contracts_2
public import Intercom_Types

extension Intercom.Path.Conversations {
    public struct Deleted: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Conversations {
    public var deleted: Intercom.Path.Conversations.Deleted { .init(contract: contract) }
}

extension Intercom.Path.Conversations.Deleted {
    public func list(page: Int64? = nil, perPage: Int64? = nil, order: String? = nil) async throws(Intercom.Failure) -> Intercom.DeletedConversationList {
        try await self.contract.conversations.deleted.list(IntercomContracts2.Conversations.Deleted.Request.ListQuery(page: page, perPage: perPage, order: order))
    }
}
