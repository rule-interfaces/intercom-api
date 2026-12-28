public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Intercom_Types
public import Interface
import JSON

extension IntercomContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deleted: Deleted.Interface, Sendable {
        public protocol Interface {
            func list(_ query: IntercomContracts2.Conversations.Deleted.Request.ListQuery) async throws(Intercom.Failure) -> Intercom.DeletedConversationList
        }
    }
}

extension IntercomContracts2.Conversations.Deleted: HTTP.Interface {}

extension IntercomContracts2.Conversations.Deleted.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations/deleted"
        HTTP.Query.form(IntercomContracts2.Conversations.Deleted.Request.ListQuery.self)
    }
}

extension IntercomContracts2.Conversations.Deleted {
    public enum Request {}
}

extension IntercomContracts2.Conversations.Deleted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, order: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.order = order
        }
    }
}
