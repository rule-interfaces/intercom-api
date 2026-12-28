public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
public import JSON
public import JSON_Macros

extension IntercomContracts1.Admins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func delete(_ query: IntercomContracts1.Admins.Remove.Request.DeleteQuery) async throws(Intercom.Failure) -> IntercomContracts1.Admins.Remove.Reply.Delete
        }
    }
}

extension IntercomContracts1.Admins.Remove: HTTP.Interface {}

extension IntercomContracts1.Admins.Remove.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admins/remove"
        HTTP.Query.form(IntercomContracts1.Admins.Remove.Request.DeleteQuery.self).minimum(1, "reassign_replies_teams") { $0.reassignRepliesTeams?.count }
    }
}

extension IntercomContracts1.Admins.Remove {
    public enum Request {}
}

extension IntercomContracts1.Admins.Remove.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var adminId: Int64
        public var reassignMessagesAdminId: Int64
        public var reassignOwnerAdminId: Int64
        public var reassignArticlesAuthorId: Int64
        public var reassignConversationsAdminId: Int64
        public var reassignRepliesTeams: [IntercomContracts1.Admins.Remove.Request.DeleteQuery.ReassignRepliesTeams]?

        public init(
            adminId: Int64,
            reassignMessagesAdminId: Int64,
            reassignOwnerAdminId: Int64,
            reassignArticlesAuthorId: Int64,
            reassignConversationsAdminId: Int64,
            reassignRepliesTeams: [IntercomContracts1.Admins.Remove.Request.DeleteQuery.ReassignRepliesTeams]? = nil
        ) {
            self.adminId = adminId
            self.reassignMessagesAdminId = reassignMessagesAdminId
            self.reassignOwnerAdminId = reassignOwnerAdminId
            self.reassignArticlesAuthorId = reassignArticlesAuthorId
            self.reassignConversationsAdminId = reassignConversationsAdminId
            self.reassignRepliesTeams = reassignRepliesTeams
        }
    }
}

extension IntercomContracts1.Admins.Remove {
    public enum Reply {}
}

extension IntercomContracts1.Admins.Remove.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var removed: String?

        public init(id: String? = nil, object: String? = nil, removed: String? = nil) {
            self.id = id
            self.object = object
            self.removed = removed
        }
    }
}

extension IntercomContracts1.Admins.Remove.Request.DeleteQuery {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReassignRepliesTeams: Hashable, Sendable, Form.Coded {
        public var teamId: Int64?
        public var assigneeId: Int64?

        public init(teamId: Int64? = nil, assigneeId: Int64? = nil) {
            self.teamId = teamId
            self.assigneeId = assigneeId
        }
    }
}
