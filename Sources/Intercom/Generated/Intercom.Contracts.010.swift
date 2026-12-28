public import Intercom_Contracts_1
public import Intercom_Types

extension Intercom.Path.Admins {
    public struct Remove: Sendable {
        package let contract: IntercomContracts.API
    }
}

extension Intercom.Path.Admins {
    public var remove: Intercom.Path.Admins.Remove { .init(contract: contract) }
}

extension Intercom.Path.Admins.Remove {
    public func delete(
        adminId: Int64,
        reassignMessagesAdminId: Int64,
        reassignOwnerAdminId: Int64,
        reassignArticlesAuthorId: Int64,
        reassignConversationsAdminId: Int64,
        reassignRepliesTeams: [IntercomContracts1.Admins.Remove.Request.DeleteQuery.ReassignRepliesTeams]? = nil
    ) async throws(Intercom.Failure) -> IntercomContracts1.Admins.Remove.Reply.Delete {
        try await self.contract.admins.remove.delete(
            IntercomContracts1.Admins.Remove.Request.DeleteQuery(
                adminId: adminId,
                reassignMessagesAdminId: reassignMessagesAdminId,
                reassignOwnerAdminId: reassignOwnerAdminId,
                reassignArticlesAuthorId: reassignArticlesAuthorId,
                reassignConversationsAdminId: reassignConversationsAdminId,
                reassignRepliesTeams: reassignRepliesTeams
            )
        )
    }
}
